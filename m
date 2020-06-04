From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 18:39:32 +0000
Message-ID: <89408.rc435471809@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc435471542@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc435471542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435471809
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook }:

It makes future updates to this line easier to read / review.
