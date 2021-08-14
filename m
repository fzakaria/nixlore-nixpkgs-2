From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: replace bugzilla patch with local file.
Date: Sat, 14 Aug 2021 00:00:55 +0000
Message-ID: <133818.rc688831830@nixpkgs.nixlore.dev>
In-Reply-To: <133818.patch.f2f811ccc347@nixpkgs.nixlore.dev>
References: <133818@nixpkgs.nixlore.dev> <133818.patch.f2f811ccc347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133818#discussion_r688831830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -76,12 +76,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./patches/3.0-immodules.cache.patch
> -
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
