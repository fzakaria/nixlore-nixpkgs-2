From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flam3, qosmic: enable on darwin
Date: Thu, 16 Jun 2022 16:07:55 +0000
Message-ID: <177892.rc899262873@nixpkgs.nixlore.dev>
In-Reply-To: <177892.rc899200347@nixpkgs.nixlore.dev>
References: <177892@nixpkgs.nixlore.dev> <177892.rc899200347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177892#discussion_r899262873
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -1,4 +1,4 @@
> -{ mkDerivation
> +{ stdenv

Oh man. Every single day a new recommendation...
Can you cite an example? Just out of curiousity.

Usually QT apps are packaged by using `libsForQt.callPackage`, and because of it they use `mkDerivation` instead of `stdenv.mkDerivation`.
