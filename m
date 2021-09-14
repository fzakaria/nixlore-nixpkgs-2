From: "maflcko" <maflcko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.21.1 -> 22.0
Date: Tue, 14 Sep 2021 12:39:56 +0000
Message-ID: <137689.rc708225988@nixpkgs.nixlore.dev>
In-Reply-To: <137689.rc708205525@nixpkgs.nixlore.dev>
References: <137689@nixpkgs.nixlore.dev> <137689.rc708205525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137689#discussion_r708225988
X-GitHub-Login: maflcko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -24,23 +24,21 @@
>  
>  with lib;
>  let
> -  version = "0.21.1";
> -  majorMinorVersion = versions.majorMinor version;
>    desktop = fetchurl {
> -    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/${majorMinorVersion}/debian/bitcoin-qt.desktop";
> +    url = "https://raw.githubusercontent.com/bitcoin-core/packaging/aacdf188e340c8292c8eae3f634eec6aa0dc3244/debian/bitcoin-qt.desktop";

There is still versioning, but it will only be done manually for the snap package, usually a few days after the release.

If this is too slow for you, an alternative would be to use the version from master?
