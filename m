From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 19:23:01 +0000
Message-ID: <190790.rc967876543@nixpkgs.nixlore.dev>
In-Reply-To: <190790.r1103344404@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev> <190790.r1103344404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967876543
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hspell/dicts.nix b/pkgs/development/libraries/hspell/dicts.nix
> @@ -2,7 +2,7 @@
>  
>  let
>    dict = variant: a: stdenv.mkDerivation ({
> -    inherit (hspell) version src patchPhase nativeBuildInputs;
> +    inherit (hspell) version src postPatch nativeBuildInputs;

Wrong.
