From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Wed, 08 Nov 2023 04:32:08 +0000
Message-ID: <260887.rc1385966118@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1385422744@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1385422744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1385966118
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      # Upstream uploaded a -1 tarball on the same release, remove on next release
> -    url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}-1.tar.bz2";
> +    url = "https://github.com/Gnucash/gnucash/releases/download/${version}/gnucash-${version}-1.tar.bz2";

Not sure if I understood what you meant, do you mean I should revert those changes to use `${pname}` instead?
fwiw was told in an earlier review ([here](https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1358702911)) to avoid parameterizing pname, which made sense to me at the time.
