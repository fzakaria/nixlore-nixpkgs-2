From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 23 Feb 2023 00:23:17 +0000
Message-ID: <163082.rc1115133274@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.f163a047f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r1115133274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/zeyple/default.nix b/pkgs/misc/zeyple/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "zeyple";
> +  version = "cc125b7";

Please use the unstable-XXXX-XX-XX format where the x's are the date of the commit
