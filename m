From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 26 Aug 2021 15:59:01 +0000
Message-ID: <135789.rc696769579@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r696769579
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix b/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix
> @@ -0,0 +1,121 @@
> [...]
> +    else throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +
> +    ptFiles = stdenv.mkDerivation {
> +      name = "PacketTracer8Drv";
> +      inherit version;
> +
> +      src = fetchurl {
> +      url = "https://archive.org/download/packet-tracer-800-build-212-mac-notarized/${srcName}";

The indent here doesn't look good :-(
