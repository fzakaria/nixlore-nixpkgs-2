From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkosi: init at 15.2-pre
Date: Sat, 19 Aug 2023 10:44:53 +0000
Message-ID: <249564.rc1299170306@nixpkgs.nixlore.dev>
In-Reply-To: <249564.rc1299156810@nixpkgs.nixlore.dev>
References: <249564@nixpkgs.nixlore.dev> <249564.rc1299156810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249564#discussion_r1299170306
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -0,0 +1,62 @@
> +{ lib
> +, pkgs
> +, fetchFromGitHub
> +, python3

Hey, thanks for your review. I'm not quite sure I understand your suggesting here. Are you suggesting to callPackage this in `pkgs/top-level/python-packages.nix`? Mkosi isn't a Python library, only a binary. That's why it's currently placed in `all-packages.nix`.
