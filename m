From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umr: init at unstable-2021-02-18
Date: Mon, 01 Mar 2021 14:54:01 +0000
Message-ID: <114754.rc584776725@nixpkgs.nixlore.dev>
In-Reply-To: <114754.patch.e6b86a37eb2e@nixpkgs.nixlore.dev>
References: <114754@nixpkgs.nixlore.dev> <114754.patch.e6b86a37eb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114754#discussion_r584776725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/umr/default.nix b/pkgs/development/misc/umr/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, bash-completion, cmake, pkg-config,
> +  libdrm, libpciaccess, llvmPackages, ncurses
> +}:

```suggestion
{ lib, stdenv, fetchgit, bash-completion, cmake, pkg-config
, libdrm, libpciaccess, llvmPackages, ncurses
}:
```
