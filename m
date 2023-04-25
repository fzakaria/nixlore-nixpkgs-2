From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: 1.36.3 -> 1.36.4
Date: Tue, 25 Apr 2023 00:29:53 +0000
Message-ID: <227454.rc1175904083@nixpkgs.nixlore.dev>
In-Reply-To: <227454.rc1175834485@nixpkgs.nixlore.dev>
References: <227454@nixpkgs.nixlore.dev> <227454.rc1175834485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227454#discussion_r1175904083
X-GitHub-Login: dotlambda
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

Oops, my bad. I just copied the hash from the expression for libdeltachat.
