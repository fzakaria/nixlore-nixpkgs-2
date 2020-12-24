From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libctemplate: 2.3 -> 2.4
Date: Thu, 24 Dec 2020 17:57:52 +0000
Message-ID: <107423.rc548661275@nixpkgs.nixlore.dev>
In-Reply-To: <107423.patch.b53d5697976f@nixpkgs.nixlore.dev>
References: <107423@nixpkgs.nixlore.dev> <107423.patch.b53d5697976f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107423#discussion_r548661275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libctemplate/default.nix b/pkgs/development/libraries/libctemplate/default.nix
> @@ -1,21 +1,27 @@
> -{ stdenv, fetchurl, python2 }:
> +{ stdenv, fetchFromGitHub, python3, autoconf, automake, libtool }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ctemplate";

```suggestion
```
