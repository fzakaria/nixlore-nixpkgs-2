From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Populate meta.pkgConfigModules for more packages
Date: Tue, 08 Aug 2023 13:40:27 +0000
Message-ID: <247939.rc1287138822@nixpkgs.nixlore.dev>
In-Reply-To: <247939.patch.1d551bd1fcee@nixpkgs.nixlore.dev>
References: <247939@nixpkgs.nixlore.dev> <247939.patch.1d551bd1fcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247939#discussion_r1287138822
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatrie/default.nix b/pkgs/development/libraries/libdatrie/default.nix
> @@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ ];
> +    pkgConfigModules = [ "datrie-2.0" ];

```suggestion
    pkgConfigModules = [ "datrie-0.2" ];
```
