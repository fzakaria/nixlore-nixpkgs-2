From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Wed, 20 Oct 2021 21:00:09 +0000
Message-ID: <142368.rc733142192@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733142192
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, codec2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lpcnetfreedv";
> +  version = "0dc5935bbf49ff3ba3c9654cc2f802838ebbaead";

There is actually a release. if there is a good reason to use unstable instead, the version should be the date of the commit:
```suggestion
  version = "2021-06-29";
```
