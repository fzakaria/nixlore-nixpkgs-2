From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.36.3 -> 1.36.4
Date: Tue, 25 Apr 2023 00:25:32 +0000
Message-ID: <227454.rc1175902690@nixpkgs.nixlore.dev>
In-Reply-To: <227454.rc1175834485@nixpkgs.nixlore.dev>
References: <227454@nixpkgs.nixlore.dev> <227454.rc1175834485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227454#discussion_r1175902690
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

Okay, I don't think I'm just holding it wrong. Hydra is failing too for deltachat-desktop: https://hydra.nixos.org/build/217089656
