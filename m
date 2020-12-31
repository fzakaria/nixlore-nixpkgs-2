From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:43:27 +0000
Message-ID: <108022.rc550419869@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/trackballs/default.nix b/pkgs/games/trackballs/default.nix
> @@ -1,24 +1,23 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "trackballs";
>    version = "1.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "trackballs";
> -    repo = "trackballs";
> +    repo = pname;

I am not against or for this style but when usually the diff is not worth it. Just a little remark for the future.
