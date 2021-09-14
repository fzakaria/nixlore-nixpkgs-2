From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 14 Sep 2021 05:34:25 +0000
Message-ID: <127790.rc707924174@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc707841828@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc707841828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r707924174
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -43,21 +43,29 @@ let
>    #
>    deriveBioc = mkDerive {
>      mkHomepage = {name, biocVersion, ...}: "https://bioconductor.org/packages/${biocVersion}/bioc/html/${name}.html";
> -    mkUrls = {name, version, biocVersion}: [ "mirror://bioc/${biocVersion}/bioc/src/contrib/${name}_${version}.tar.gz"
> -                                             "mirror://bioc/${biocVersion}/bioc/src/contrib/Archive/${name}/${name}_${version}.tar.gz"
> -                                             "mirror://bioc/${biocVersion}/bioc/src/contrib/Archive/${name}_${version}.tar.gz" ];

Sure, I added them in when I saw the whitespace changes requested in another PR review. I can't recall exactly which.

I will spin the whitespace changes from default.nix off into a new PR, we can accept or close the PR from there.
