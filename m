From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sambamba: 0.8.1 -> 0.8.2
Date: Sat, 22 Jan 2022 20:28:38 +0000
Message-ID: <155972.rc790181893@nixpkgs.nixlore.dev>
In-Reply-To: <155972.patch.cc88016245a3@nixpkgs.nixlore.dev>
References: <155972@nixpkgs.nixlore.dev> <155972.patch.cc88016245a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155972#discussion_r790181893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sambamba/default.nix b/pkgs/applications/science/biology/sambamba/default.nix
> @@ -1,27 +1,28 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, python3, which, ldc, zlib }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch

```suggestion
```
