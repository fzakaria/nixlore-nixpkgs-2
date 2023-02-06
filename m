From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.7.0 -> 1.7.2
Date: Mon, 06 Feb 2023 20:53:19 +0000
Message-ID: <214608.r1285992520@nixpkgs.nixlore.dev>
In-Reply-To: <214608@nixpkgs.nixlore.dev>
References: <214608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214608#pullrequestreview-1285992520
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, nixpkgs-review happy on x86_64.

Result of `nixpkgs-review pr 214608` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pantheon.file-roller

  94 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd ,apacheHttpdPackages_2_4.apacheHttpd ,apacheHttpd_2_4)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- mod_ca (apacheHttpdPackages.mod_ca)
- mod_crl (apacheHttpdPackages.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- mod_csr (apacheHttpdPackages.mod_csr)
- mod_dnssd (apacheHttpdPackages.mod_dnssd)
- mod_fastcgi (apacheHttpdPackages.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- mod_ocsp (apacheHttpdPackages.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- mod_pkcs12 (apacheHttpdPackages.mod_pkcs12)
- mod_python (apacheHttpdPackages.mod_python)
- mod_scep (apacheHttpdPackages.mod_scep)
- mod_spkac (apacheHttpdPackages.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mod_timestamp (apacheHttpdPackages.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apr
- aprutil
- cabal2nix
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- dep2nix
- dropbox-cli
- eiciel
- git-doc
- gitFull
- gitSVN
- gnome.file-roller
- gnome.gnome-control-center
- gnome.gnome-terminal
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- haskellPackages.cabal2nix-unstable
- haxe (haxe_4_2)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_3_2
- haxe_3_4
- haxe_4_0
- haxe_4_1
- hydra_unstable
- log4cxx
- mapcache
- mate.mate-user-share
- modsecurity_standalone
- nautilus-open-any-terminal
- neko
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- pantheon.file-roller-contract
- patroni
- perl534Packages.GoferTransporthttp
- perl534Packages.SVNSimple
- perl534Packages.libeq2
- perl534Packages.mod_perl2
- perl536Packages.GoferTransporthttp
- perl536Packages.SVNSimple
- perl536Packages.libapreq2
- perl536Packages.mod_perl2
- phosh
- phosh-mobile-settings
- python310Packages.pysvn
- ydiff (python310Packages.ydiff)
- python311Packages.pysvn
- python311Packages.ydiff
- rabbitvcs
- rapidsvn
- redwax-tool
- serf
- simgear
- subversion
- subversionClient
- svn-all-fast-export
- svn2git
- svnfs
- tomcat-native
- tomcat_connectors
- vcstool
- wp4nix
- xsecurelock
- zkfuse

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
