From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Fri, 04 Mar 2022 22:57:07 +0000
Message-ID: <161522.rc819971359@nixpkgs.nixlore.dev>
In-Reply-To: <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r819971359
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

Yeah sure but why is the file split? We can achieve everything done here in one file. And overriding src is way easier than providing an input for version and hash.
