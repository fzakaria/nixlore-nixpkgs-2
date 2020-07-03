From: "dramaturg" <dramaturg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emu2: init at unstable-2020-06-04
Date: Fri, 03 Jul 2020 18:43:12 +0000
Message-ID: <91193.rc449680598@nixpkgs.nixlore.dev>
In-Reply-To: <91193.rc449385869@nixpkgs.nixlore.dev>
References: <91193@nixpkgs.nixlore.dev> <91193.rc449385869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91193#discussion_r449680598
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/emu2/default.nix b/pkgs/misc/emulators/emu2/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "emu2";
> +  version = "unstable-2020-06-04";

There are no release so there is nothing to tag :-)
