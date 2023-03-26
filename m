From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sca2d: init at 0.2.0
Date: Sun, 26 Mar 2023 12:33:12 +0000
Message-ID: <223097.rc1148545542@nixpkgs.nixlore.dev>
In-Reply-To: <223097.rc1148544968@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev> <223097.rc1148544968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097#discussion_r1148545542
X-GitHub-Login: traxys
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

Sorry I didn't understand your point ? I took gdtoolkit (https://github.com/NixOS/nixpkgs/blob/798fd6a3ffb7fae359f6e02a379bfb188d54fcad/pkgs/development/tools/gdtoolkit/default.nix#L7-L17) as example
