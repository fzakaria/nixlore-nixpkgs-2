From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sca2d: init at 0.2.0
Date: Mon, 27 Mar 2023 07:47:34 +0000
Message-ID: <223097.rc1148915909@nixpkgs.nixlore.dev>
In-Reply-To: <223097.rc1148544968@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev> <223097.rc1148544968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097#discussion_r1148915909
X-GitHub-Login: GaetanLepage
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

@SuperSandro2000 are you taking about using [`overridePythonAttrs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/python-packages-base.nix#L16-L34) ?
