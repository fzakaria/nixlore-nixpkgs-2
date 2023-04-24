From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.36.3 -> 1.36.4
Date: Mon, 24 Apr 2023 22:27:23 +0000
Message-ID: <227454.rc1175834485@nixpkgs.nixlore.dev>
In-Reply-To: <227454.patch.c6902b86521c@nixpkgs.nixlore.dev>
References: <227454@nixpkgs.nixlore.dev> <227454.patch.c6902b86521c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227454#discussion_r1175834485
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -21,12 +21,12 @@
> [...]
>  let
>    libdeltachat' = libdeltachat.overrideAttrs (old: rec {
> -    version = "1.112.7";
> +    version = "1.112.8";
>      src = fetchFromGitHub {
>        owner = "deltachat";
>        repo = "deltachat-core-rust";
>        rev = version;

Did this actually build at the time this was merged?

It looks like upstream revs here are `v${version}` https://github.com/deltachat/deltachat-core-rust/releases/tag/v1.112.8 and this fetch 404's locally for me (noticed while nixpkgs-review'ing another PR)
