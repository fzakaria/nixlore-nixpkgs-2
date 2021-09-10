From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Fri, 10 Sep 2021 22:04:28 +0000
Message-ID: <135789.rc706493900@nixpkgs.nixlore.dev>
In-Reply-To: <135789.rc706176407@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.rc706176407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r706493900
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix b/pkgs/applications/networking/cisco-packet-tracer/customRequireFile.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +{ filename
> +, version
> +, sha256
> +}: requireFile {
> +  name = filename;
> +  message = ''
> +    Unfortunately, we cannot download the file ${filename} automatically.

Because there is no fallback URL anymore I think the default `requireFile` message is good enough
