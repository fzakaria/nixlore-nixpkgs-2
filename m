From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 24 Mar 2021 18:50:21 +0000
Message-ID: <117451.rc600776449@nixpkgs.nixlore.dev>
In-Reply-To: <117451.patch.0794d5ea9fa0@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev> <117451.patch.0794d5ea9fa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#discussion_r600776449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix b/pkgs/applications/version-management/git-and-tools/diff-so-fancy/default.nix
> @@ -1,6 +1,6 @@
> -{lib, stdenv, git, perl, ncurses, coreutils, fetchFromGitHub, makeWrapper, ...}:
> +{lib, stdenvNoCC, git, perl, ncurses, coreutils, fetchFromGitHub, makeWrapper, ...}:

```suggestion
{lib, stdenvNoCC, git, perl, ncurses, coreutils, fetchFromGitHub, makeWrapper }:
```
