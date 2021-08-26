From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 26 Aug 2021 16:01:34 +0000
Message-ID: <135789.rc696771823@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r696771823
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix b/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix
> @@ -0,0 +1,121 @@
> [...]
> +      inherit version;
> +
> +      src = fetchurl {
> +      url = "https://archive.org/download/packet-tracer-800-build-212-mac-notarized/${srcName}";
> +      sha256 = "c9a78f9d1ee63fa421d3c531e9e1c209e425ba84d78c8e606594e4e59df535c9";
> +    };
> +
> +    nativeBuildInputs = [

I am not sure about this, but are all of these nativeBuildInputs?
