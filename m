From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vendir: init at 0.17.0
Date: Sat, 27 Mar 2021 19:28:11 +0000
Message-ID: <117824.rc602782814@nixpkgs.nixlore.dev>
In-Reply-To: <117824.patch.6db0ff627b94@nixpkgs.nixlore.dev>
References: <117824@nixpkgs.nixlore.dev> <117824.patch.6db0ff627b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117824#discussion_r602782814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vendir/default.nix b/pkgs/development/tools/vendir/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
```
