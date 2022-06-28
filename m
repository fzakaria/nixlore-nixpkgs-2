From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Tue, 28 Jun 2022 03:03:55 +0000
Message-ID: <178749.rc907985366@nixpkgs.nixlore.dev>
In-Reply-To: <178749.rc907940002@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.rc907940002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r907985366
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -33,14 +36,22 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
> -    autoreconfHook
> +    meson
>      docbook_xsl
>      pkg-config
>    ];
>  
> +  patches = [ ./0001-tests-fix-warnings.patch ]; # https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f

You know, I remember trying to get the `.patch` of a commit like that via the URL and it just didn't work, I guess I didn't quite use the right URL. That is definitely the better method, updating the PR now.
