From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.11 -> 7.0.1
Date: Thu, 22 Apr 2021 03:00:57 +0000
Message-ID: <120130.rc618046888@nixpkgs.nixlore.dev>
In-Reply-To: <120130.patch.1147c815df53@nixpkgs.nixlore.dev>
References: <120130@nixpkgs.nixlore.dev> <120130.patch.1147c815df53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120130#discussion_r618046888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ace/default.nix b/pkgs/development/libraries/ace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ace";
> -  version = "6.5.11";
> +  version = "7.0.1";
>  
>    src = fetchurl {
>      url = "http://download.dre.vanderbilt.edu/previous_versions/ACE-${version}.tar.bz2";

```suggestion
    url = "https://download.dre.vanderbilt.edu/previous_versions/ACE-${version}.tar.bz2";
```
