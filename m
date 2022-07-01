From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 03:34:32 +0000
Message-ID: <179732.rc911588630@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc911479225@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc911479225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911588630
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {

I did not know about this. Updated.
