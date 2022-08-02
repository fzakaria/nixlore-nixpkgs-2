From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: unpin go 1.17
Date: Tue, 02 Aug 2022 23:21:34 +0000
Message-ID: <184919.rc936109790@nixpkgs.nixlore.dev>
In-Reply-To: <184919.patch.f3e8b609c30a@nixpkgs.nixlore.dev>
References: <184919@nixpkgs.nixlore.dev> <184919.patch.f3e8b609c30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184919#discussion_r936109790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubectx/default.nix b/pkgs/development/tools/kubectx/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +{ lib, buildGoModule, fetchFromGitHub, fetchpatch, installShellFiles }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
```
fetchpatch is not used?
