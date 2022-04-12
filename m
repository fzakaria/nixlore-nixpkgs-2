From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Tue, 12 Apr 2022 12:13:38 +0000
Message-ID: <161162.rc848364167@nixpkgs.nixlore.dev>
In-Reply-To: <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev> <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r848364167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,6 +116,13 @@ stdenv.mkDerivation {
>    patchFlags = [];
>  
>    patches = patches
> +  ++ optional (versionOlder version "1.70") (fetchpatch {

I am not sure if there is any order here but maybe put it betweenline 137 and 138?
