From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: init at 1.8.15
Date: Fri, 30 Apr 2021 08:10:53 +0000
Message-ID: <93583.rc623696180@nixpkgs.nixlore.dev>
In-Reply-To: <93583.patch.26c7046f06a1@nixpkgs.nixlore.dev>
References: <93583@nixpkgs.nixlore.dev> <93583.patch.26c7046f06a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93583#discussion_r623696180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "okteteo";
> +  version = "1.8.15";
> +
> +  goPackagePath = "github.com/okteto/okteto";

This needs to be removed but I am not sure why ofborg does not fail because it does when I manually build it.

```
error: `goPackagePath` is not needed with `buildGoModule`
```
