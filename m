From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Wed, 07 Jun 2023 14:15:09 +0000
Message-ID: <236382.rc1221677875@nixpkgs.nixlore.dev>
In-Reply-To: <236382.rc1221634463@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.rc1221634463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1221677875
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/luametatex/default.nix b/pkgs/tools/typesetting/tex/luametatex/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, ... }:
> +stdenv.mkDerivation rec {

implemented, even though It's not particularly useful in this instance (the only attribute that is "reused" is `version`, and it cannot be meaningfully overriden without also overriding the only instance where it's used either anyway)
