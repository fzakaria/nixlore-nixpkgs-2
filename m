From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Tue, 07 Nov 2023 19:06:20 +0000
Message-ID: <260887.rc1385422744@nixpkgs.nixlore.dev>
In-Reply-To: <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1385422744
X-GitHub-Login: bjornfor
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

This pname hunk (and the one at the end serve no purpose in this patch.
