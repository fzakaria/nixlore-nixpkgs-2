From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sca2d: init at 0.2.0
Date: Sun, 26 Mar 2023 12:29:57 +0000
Message-ID: <223097.rc1148544968@nixpkgs.nixlore.dev>
In-Reply-To: <223097.patch.047cb6195d5c@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev> <223097.patch.047cb6195d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097#discussion_r1148544968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sca2d/default.nix b/pkgs/development/tools/sca2d/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, python3
> +, fetchFromGitLab
> +, fetchFromGitHub
> +}:
> +let
> +  lark010 = python3.pkgs.lark.overrideAttrs (old: rec {

This just be fine via python package overwrites otherwise it is not reliable
