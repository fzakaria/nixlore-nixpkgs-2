From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recoll: init
Date: Mon, 05 Apr 2021 15:06:12 +0000
Message-ID: <118574.rc607140315@nixpkgs.nixlore.dev>
In-Reply-To: <118574.patch.af9ea7040c52@nixpkgs.nixlore.dev>
References: <118574@nixpkgs.nixlore.dev> <118574.patch.af9ea7040c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118574#discussion_r607140315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -48,10 +48,12 @@ mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    file pkg-config python3Packages.setuptools which
> +  ];
>  
> -  buildInputs = with python3Packages; [
> -    bison chmlib file python setuptools which xapian zlib
> +  buildInputs = [
> +    bison chmlib python3Packages.python xapian zlib

```suggestion
    bison chmlib python3 xapian zlib
```
