From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellaris: init at 3.1.2.50367
Date: Mon, 15 Nov 2021 12:02:14 +0000
Message-ID: <141610.rc749261851@nixpkgs.nixlore.dev>
In-Reply-To: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev> <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610#discussion_r749261851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-gog-package/gogextract.nix b/pkgs/build-support/build-gog-package/gogextract.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, python3, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  pname = "gogextract";
> +  version = "6601b32feacecd18bc12f0a4c23a063c3545a095";

Please use the unstable-XXXX-XX-XX format and insert the date of the commit.
