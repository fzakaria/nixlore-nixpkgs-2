From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Fri, 07 Jul 2023 16:16:45 +0000
Message-ID: <241314.rc1256083452@nixpkgs.nixlore.dev>
In-Reply-To: <241314.patch.aecfcd8d4656@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.patch.aecfcd8d4656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1256083452
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -0,0 +1,41 @@
> +{ mkYarnPackage
> +, fetchFromGitHub
> +, fetchYarnDeps
> +, lib
> +}:
> +mkYarnPackage rec {

```suggestion
, lib
}:

mkYarnPackage rec {
```
