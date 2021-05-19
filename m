From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: install AUTORS again
Date: Wed, 19 May 2021 00:31:36 +0000
Message-ID: <123533.rc634836408@nixpkgs.nixlore.dev>
In-Reply-To: <123533.patch.ea78a9a3ad62@nixpkgs.nixlore.dev>
References: <123533@nixpkgs.nixlore.dev> <123533.patch.ea78a9a3ad62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123533#discussion_r634836408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -20,8 +20,9 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "jnsh";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
> +    rev =  version;
> +    sha256 = "BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
> +    fetchSubmodules = false;

`fetchSubmodules` is false by default:

https://github.com/NixOS/nixpkgs/blob/4e211c1b09e70a1c4d0c164ea51497fd31c30c0b/pkgs/build-support/fetchgithub/default.nix#L4
