From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Sun, 17 Oct 2021 17:44:17 +0000
Message-ID: <141264.rc730451290@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc726270470@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc726270470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r730451290
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,143 @@
> [...]
> +, http-parser
> +}:
> +
> +rec {
> +  ffmpeg-jami = ffmpeg.overrideAttrs (old:
> +    with builtins; let
> +      patch-src = src + "/daemon/contrib/src/ffmpeg/";
> +      findArgs = regex: map head

Done.
