From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:08:36 +0000
Message-ID: <112972.rc575632484@nixpkgs.nixlore.dev>
In-Reply-To: <112972.patch.1638776b7b6a@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.patch.1638776b7b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575632484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/botamusique/default.nix b/pkgs/tools/audio/botamusique/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  python3Packages,
> +  coreutils,
> +  nix-prefetch-git,
> +  jq,
> +  nodePackages
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, python3Packages
, coreutils
, nix-prefetch-git
, jq
, nodePackages
}:
```
Generally pkgs shouldn't be used as an input.
