From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 20:21:21 +0000
Message-ID: <180732.rc932635150@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932591896@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932591896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932635150
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/platform-folders/default.nix b/pkgs/development/libraries/platform-folders/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, static ? stdenv.hostPlatform.isStatic }:

I copied this pattern from another package, but I've now removed it since it's not that useful and probably an anti-pattern
