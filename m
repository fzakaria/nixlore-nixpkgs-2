From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.10.0 -> 1.11.0
Date: Thu, 15 Jul 2021 16:57:23 +0000
Message-ID: <130272.rc670650654@nixpkgs.nixlore.dev>
In-Reply-To: <130272.patch.2a933f403268@nixpkgs.nixlore.dev>
References: <130272@nixpkgs.nixlore.dev> <130272.patch.2a933f403268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130272#discussion_r670650654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtest/default.nix b/pkgs/development/libraries/gtest/default.nix
> @@ -2,24 +2,19 @@
> [...]
>      rev = "release-${version}";
> -    sha256 = "1zbmab9295scgg4z2vclgfgjchfjailjnvzc6f5x9jvlsdi3dpwz";
> +    hash = "sha256-SjlJxushfry13RGA7BCjYC9oZqV4z6x8dOiHfl/wpF0=";
>    };
>  
>    patches = [
>      ./fix-cmake-config-includedir.patch
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
