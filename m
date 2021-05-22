From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Sat, 22 May 2021 11:12:00 +0000
Message-ID: <123986.rc637390299@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.6decbaa747c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r637390299
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,50 @@
> +{ pkgs, ocamlPackages, fetchFromGitHub, lib }:

Take advantage of `callPackage`.

```suggestion
{  ocamlPackages, fetchFromGitHub, lib, zlib, pkg-config }:
```
