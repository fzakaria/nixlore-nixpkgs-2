From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-bars: init at 2023-08-08
Date: Tue, 08 Aug 2023 21:17:45 +0000
Message-ID: <247982.rc1287698636@nixpkgs.nixlore.dev>
In-Reply-To: <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
References: <247982@nixpkgs.nixlore.dev> <247982.patch.f4ef1153c6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247982#discussion_r1287698636
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-bars/default.nix b/pkgs/applications/version-management/git-bars/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, python3Packages, git }:
> +
> +python3Packages.buildPythonApplication rec {

Your derivation doesn't require `rec` as far as I can tell?
