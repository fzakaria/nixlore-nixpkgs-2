From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Mon, 03 Jul 2023 21:33:05 +0000
Message-ID: <241314.rc1251293056@nixpkgs.nixlore.dev>
In-Reply-To: <241314.patch.aecfcd8d4656@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.patch.aecfcd8d4656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1251293056
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchFromGitHub
> +, fetchYarnDeps
> +, lib
> +, ...
> +}:
> +mkYarnPackage rec {
> +  pname = "lxd-ui";
> +  version = "0.0.1";

```suggestion
  version = "unstable-2023-07-03";
```

Upstream does not yet have a version for this (if they ever will) so we need to version this as unstable per the manual.
