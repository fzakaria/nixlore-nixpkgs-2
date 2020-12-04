From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2020-10-27
Date: Fri, 04 Dec 2020 19:47:24 +0000
Message-ID: <105903.rc536340391@nixpkgs.nixlore.dev>
In-Reply-To: <105903.patch.68f1e82b6383@nixpkgs.nixlore.dev>
References: <105903@nixpkgs.nixlore.dev> <105903.patch.68f1e82b6383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105903#discussion_r536340391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub }:

```suggestion
{ stdenv, fetchFromGitHub, installShellFiles }:
```
