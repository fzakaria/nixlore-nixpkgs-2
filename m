From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Mon, 07 Mar 2022 15:48:02 +0000
Message-ID: <161522.rc820837806@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc819971359@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc819971359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r820837806
X-GitHub-Login: SuperSandro2000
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

Yes, please add that as a comment. Now it makes more sense why you choose to do it like this.
