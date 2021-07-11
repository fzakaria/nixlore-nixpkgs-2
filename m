From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: init at unstable-2021-07-09
Date: Sun, 11 Jul 2021 16:33:08 +0000
Message-ID: <129815.rc667505969@nixpkgs.nixlore.dev>
In-Reply-To: <129815.patch.7a979a332573@nixpkgs.nixlore.dev>
References: <129815@nixpkgs.nixlore.dev> <129815.patch.7a979a332573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129815#discussion_r667505969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "difftastic";
> +  version = "unstable-2021-07-09";

```suggestion
  version = "0.3";
```
