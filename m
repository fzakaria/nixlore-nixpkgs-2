From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Tue, 08 Dec 2020 02:02:05 +0000
Message-ID: <101790.rc537975376@nixpkgs.nixlore.dev>
In-Reply-To: <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev> <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#discussion_r537975376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngt/default.nix b/pkgs/development/libraries/ngt/default.nix
> @@ -1,15 +1,20 @@
> -{ stdenv, fetchFromGitHub, cmake }:
> +{ stdenv, fetchFromGitHub, cmake, llvmPackages, enableAVX ? true }:

```suggestion
{ stdenv, fetchFromGitHub, cmake, llvmPackages, enableAVX ? false }:
```
