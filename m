From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: fix build on case-insensitive filesystems
Date: Tue, 26 Jan 2021 19:20:17 +0000
Message-ID: <110685.rc564769868@nixpkgs.nixlore.dev>
In-Reply-To: <110685.patch.3600332cc14f@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev> <110685.patch.3600332cc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685#discussion_r564769868
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darling/default.nix b/pkgs/os-specific/darwin/darling/default.nix
> @@ -1,19 +1,14 @@
> -{stdenv, lib, fetchzip}:
> +{ lib, stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
>    pname = "darling";
>    name = pname;

```suggestion
  version = "unstable-2020-04-26";
```
