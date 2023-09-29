From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quorum: 2.5.0 -> 23.4.0
Date: Fri, 29 Sep 2023 07:35:07 +0000
Message-ID: <257967.rc1341018085@nixpkgs.nixlore.dev>
In-Reply-To: <257967.patch.ebfac7d56693@nixpkgs.nixlore.dev>
References: <257967@nixpkgs.nixlore.dev> <257967.patch.ebfac7d56693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257967#discussion_r1341018085
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/quorum/default.nix b/pkgs/applications/blockchains/quorum/default.nix
> @@ -1,39 +1,33 @@
> -{ lib, fetchFromGitHub, buildGoPackage, git, which, removeReferencesTo, go }:
> +{ lib, fetchFromGitHub, buildGoModule, git, which }:

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```
