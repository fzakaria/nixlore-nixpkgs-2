From: "rraval" <rraval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfshare: init at 2.0.0
Date: Tue, 25 May 2021 15:36:39 +0000
Message-ID: <123762.rc638916288@nixpkgs.nixlore.dev>
In-Reply-To: <123762.rc637414383@nixpkgs.nixlore.dev>
References: <123762@nixpkgs.nixlore.dev> <123762.rc637414383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123762#discussion_r638916288
X-GitHub-Login: rraval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gfshare/default.nix b/pkgs/tools/security/gfshare/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchgit, autoreconfHook }: stdenv.mkDerivation rec {
> +  pname = "gfshare";

Thank you for reviewing.
