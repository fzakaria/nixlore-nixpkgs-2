From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kubecfg: install shell completions
Date: Thu, 21 Oct 2021 11:12:35 +0000
Message-ID: <142449.rc733569997@nixpkgs.nixlore.dev>
In-Reply-To: <142449.patch.3bab9062b349@nixpkgs.nixlore.dev>
References: <142449@nixpkgs.nixlore.dev> <142449.patch.3bab9062b349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142449#discussion_r733569997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
> @@ -1,6 +1,4 @@
> -{ lib, buildGoPackage, fetchFromGitHub, ... }:
> -
> -let version = "0.21.0"; in
> +{ lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
>  
>  buildGoPackage {
>    pname = "kubecfg";

```suggestion
buildGoPackage rec {
  pname = "kubecfg";
```
