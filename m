From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.8.2 -> 0.10.0
Date: Fri, 19 Mar 2021 12:49:19 +0000
Message-ID: <116794.rc597651271@nixpkgs.nixlore.dev>
In-Reply-To: <116794.patch.41739638187c@nixpkgs.nixlore.dev>
References: <116794@nixpkgs.nixlore.dev> <116794.patch.41739638187c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116794#discussion_r597651271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -1,26 +1,38 @@
> -{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +{ lib, buildGoModule, fetchFromGitHub, fetchzip, installShellFiles }:
> +
> +let
> +  fluxVersion = "0.10.0";

```suggestion
  version = "0.10.0";
```
