From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: fix invalid url
Date: Sun, 24 Sep 2023 19:09:07 +0000
Message-ID: <257120.rc1335231938@nixpkgs.nixlore.dev>
In-Reply-To: <257120.patch.158a8e4dad67@nixpkgs.nixlore.dev>
References: <257120@nixpkgs.nixlore.dev> <257120.patch.158a8e4dad67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257120#discussion_r1335231938
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/clonehero/default.nix b/pkgs/games/clonehero/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.0.0.4080";
>  
>    src = fetchurl {
> -    url = "https://pubdl.clonehero.net/clonehero-v${finalAttrs.version}-final/clonehero-linux.tar.xz";
> +    url = "https://github.com/clonehero-game/releases/releases/download/V1.0.0.4080/CloneHero-linux.tar.xz";

Why are you dropping finalAttrs.version? Please keep it.
