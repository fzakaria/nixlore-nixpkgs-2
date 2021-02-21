From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sbt install check phase
Date: Sun, 21 Feb 2021 18:57:30 +0000
Message-ID: <113920.rc579849518@nixpkgs.nixlore.dev>
In-Reply-To: <113920.patch.f47384e16b3c@nixpkgs.nixlore.dev>
References: <113920@nixpkgs.nixlore.dev> <113920.patch.f47384e16b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113920#discussion_r579849518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
> @@ -1,5 +1,18 @@
> [...]
> +, writeScript
> +, common-updater-scripts
> +, git
> +, nixfmt
> +, nix
> +, coreutils
> +, gnused
> +, nixosTests

```suggestion
```
