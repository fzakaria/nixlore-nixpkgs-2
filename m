From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpg-cli: init at 0.2.0
Date: Thu, 27 May 2021 01:19:25 +0000
Message-ID: <124539.rc640223530@nixpkgs.nixlore.dev>
In-Reply-To: <124539.patch.bfcd6bd009d2@nixpkgs.nixlore.dev>
References: <124539@nixpkgs.nixlore.dev> <124539.patch.bfcd6bd009d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124539#discussion_r640223530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rpg-cli/default.nix b/pkgs/games/rpg-cli/default.nix
> @@ -0,0 +1,32 @@
> +{ rustPlatform, fetchFromGitHub, lib }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rpg-cli";
> +  version = "0.2.0";

```suggestion
  version = "unstable-2021-05-27";
```
