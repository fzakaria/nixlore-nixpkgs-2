From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 19:49:44 +0000
Message-ID: <179808.rc912218636@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912218636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -1,16 +1,28 @@
> -{ lib, stdenv, fetchFromGitHub, nodejs, bash, nodePackages }:
> +{ lib, stdenv, fetchFromGitHub, nodejs, bash, nodePackages, unzip }:
>  
>  stdenv.mkDerivation rec {
> -  version = "unstable-2022-06-10";
> +  version = "unstable-2022-06-27";
>    pname = "openasar";

```suggestion
  pname = "openasar";
  version = "unstable-2022-06-27";
```
