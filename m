From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Sat, 25 Jun 2022 18:41:09 +0000
Message-ID: <178807.rc906712695@nixpkgs.nixlore.dev>
In-Reply-To: <178807.patch.019bb41bdce2@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.patch.019bb41bdce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r906712695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -1,6 +1,7 @@
>  {
>    lib, stdenv,
>    fetchFromGitHub,
> +  catch2,
>    cmake,
>    gtest,
>    python3,

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, catch2
, cmake
, gtest
, python3
```
and so on
