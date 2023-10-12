From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: add mplus, yasashisa-gothic: init at 0-unstable-2014-03-13
Date: Thu, 12 Oct 2023 22:00:02 +0000
Message-ID: <259421.rc1357476878@nixpkgs.nixlore.dev>
In-Reply-To: <259421.r1675279801@nixpkgs.nixlore.dev>
References: <259421@nixpkgs.nixlore.dev> <259421.r1675279801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259421#discussion_r1357476878
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/yasashisa-gothic/default.nix b/pkgs/data/fonts/yasashisa-gothic/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenvNoCC, fetchzip, ... }:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "yasashisa-gothic";
> +  version = "unstable-2023-10-06";

The newest date in the zip is 2014-03-13
