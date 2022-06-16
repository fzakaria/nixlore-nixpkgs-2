From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flam3, qosmic: enable on darwin
Date: Thu, 16 Jun 2022 15:17:28 +0000
Message-ID: <177892.rc899200347@nixpkgs.nixlore.dev>
In-Reply-To: <177892.patch.e6ef6b680f11@nixpkgs.nixlore.dev>
References: <177892@nixpkgs.nixlore.dev> <177892.patch.e6ef6b680f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177892#discussion_r899200347
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -1,4 +1,4 @@
> -{ mkDerivation
> +{ stdenv

not sure if there's any conventions on whether it's better to pull in all of `stdenv` or just the things needed for a particular derivation - this is OK by me.
