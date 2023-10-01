From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 5.3 -> 5.4
Date: Sun, 01 Oct 2023 08:00:13 +0000
Message-ID: <257227.rc1342095177@nixpkgs.nixlore.dev>
In-Reply-To: <257227.rc1342024434@nixpkgs.nixlore.dev>
References: <257227@nixpkgs.nixlore.dev> <257227.rc1342024434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257227#discussion_r1342095177
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -26,12 +27,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "gnucash";
> -  version = "5.3";
> +  version = "5.4";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}.tar.bz2";

Huh, they reuploaded a separate `-1` tarball, but on the same release.
I'll leave the version on 5.4 as that's still the upstream release, but add a -1 on the fetchurl for now.
