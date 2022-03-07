From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Mon, 07 Mar 2022 20:14:27 +0000
Message-ID: <161522.rc821066977@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc819971359@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc819971359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821066977
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
> @@ -0,0 +1,78 @@
> +{ lib
> +, pkgs
> +, stdenv
> +, fetchFromGitHub
> +, pkgsCross
> +  # Make it easy for users to build different versions of DXVK if those have better compatability
> +  # with their games.

Latest commits include an explanation:

> DXVK needs to be a separate derivation because it’s actually a set of DLLs for Windows that
> needs to be built with a cross-compiler.
