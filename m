From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: update metadata
Date: Tue, 27 Apr 2021 10:28:16 +0000
Message-ID: <120824.rc621078767@nixpkgs.nixlore.dev>
In-Reply-To: <120824.patch.e9b9feac84b4@nixpkgs.nixlore.dev>
References: <120824@nixpkgs.nixlore.dev> <120824.patch.e9b9feac84b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120824#discussion_r621078767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    homepage = "http://srombauts.github.com/SQLiteCpp";
> +    homepage = "http://srombauts.github.io/SQLiteCpp";

```suggestion
    homepage = "https://srombauts.github.io/SQLiteCpp/";
```
