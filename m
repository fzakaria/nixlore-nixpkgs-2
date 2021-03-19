From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fission: init at 1.12.0
Date: Fri, 19 Mar 2021 09:31:12 +0000
Message-ID: <116148.rc597526789@nixpkgs.nixlore.dev>
In-Reply-To: <116148.patch.1b0385825b3a@nixpkgs.nixlore.dev>
References: <116148@nixpkgs.nixlore.dev> <116148.patch.1b0385825b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116148#discussion_r597526789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fission/default.nix b/pkgs/development/tools/fission/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, buildGoModule, ... }:

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```
