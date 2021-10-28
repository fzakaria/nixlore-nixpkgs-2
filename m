From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.teleport: init at 7.3.0
Date: Thu, 28 Oct 2021 16:08:29 +0000
Message-ID: <138972.rc738545269@nixpkgs.nixlore.dev>
In-Reply-To: <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
References: <138972@nixpkgs.nixlore.dev> <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138972#discussion_r738545269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +buildGoModule rec {

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:

buildGoModule rec {
```
