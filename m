From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.0 -> 7.5.1
Date: Thu, 31 Aug 2023 14:53:30 +0000
Message-ID: <252570.c1701202957@nixpkgs.nixlore.dev>
In-Reply-To: <252570@nixpkgs.nixlore.dev>
References: <252570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252570#issuecomment-1701202957
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252570` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- hasura-graphql-engine
- linuxKernel.packages.linux_4_14.ax99100
- linuxKernel.packages.linux_4_14_hardened.ax99100
- linuxKernel.packages.linux_4_19.ax99100
- linuxKernel.packages.linux_4_19_hardened.ax99100
- stack2nix

  19 packages failed to build:

- echidna
- emacsPackages.ada-mode
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- linuxKernel.packages.linux_5_10.ax99100
- privacyidea
- privacyidea.dist
- python310Packages.git-annex-adapter
- python310Packages.git-annex-adapter.dist
- python310Packages.heudiconv
- python310Packages.heudiconv.dist
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.git-annex-adapter
- python311Packages.git-annex-adapter.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist

  169 packages built:

- acltoolkit
- acltoolkit.dist
- adenum
- apachetomcatscanner
- apachetomcatscanner.dist
- bloodhound-py
- bloodhound-py.dist
- bwbasic
- cabal2nix
- cabal2nix-unwrapped
- certipy (python310Packages.certipy-ad)
- certipy.dist (python310Packages.certipy-ad.dist)
- certsync
- certsync.dist
- classicube
- coercer
- coercer.dist
- crackmapexec
- crackmapexec.dist
- datalad
- datalad.dist
- dhall-nix
- dos2unix
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-fortress-packages.soundSense
- edid-generator
- elmPackages.elm-coverage
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json
- enum4linux-ng
- enum4linux-ng.dist
- erosmb
- erosmb.dist
- fmtoy
- git-annex
- git-annex.doc
- halfempty
- hpack
- isabelle
- isabelle-components.isabelle-linter
- keepwn
- keepwn.dist
- kerbrute
- kerbrute.dist
- koka
- ldapdomaindump (python310Packages.ldapdomaindump)
- ldapdomaindump.dist (python310Packages.ldapdomaindump.dist)
- ldapmonitor
- ldeep
- ldeep.dist
- libpgf
- linuxKernel.packages.linux_5_10_hardened.ax99100
- linuxKernel.packages.linux_5_15.ax99100
- linuxKernel.packages.linux_5_15_hardened.ax99100
- linuxKernel.packages.linux_5_4.ax99100
- linuxKernel.packages.linux_5_4_hardened.ax99100
- linuxKernel.packages.linux_6_1.ax99100
- linuxKernel.packages.linux_hardened.ax99100 (linuxKernel.packages.linux_6_1_hardened.ax99100)
- linuxKernel.packages.linux_6_4.ax99100
- linuxKernel.packages.linux_6_4_hardened.ax99100
- linuxKernel.packages.linux_6_5.ax99100
- linuxKernel.packages.linux_latest_libre.ax99100
- linuxKernel.packages.linux_libre.ax99100
- linuxKernel.packages.linux_lqx.ax99100
- linuxKernel.packages.linux_testing_bcachefs.ax99100
- linuxKernel.packages.linux_xanmod.ax99100
- linuxKernel.packages.linux_xanmod_latest.ax99100 (linuxKernel.packages.linux_xanmod_stable.ax99100)
- linuxKernel.packages.linux_zen.ax99100
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- meshcentral
- mitmproxy (python310Packages.mitmproxy)
- mitmproxy.dist (python310Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mkclean
- msldapdump
- naproche
- naproche.doc
- networkminer
- openraPackages_2019.engines.bleed
- openraPackages_2019.engines.playtest
- openraPackages_2019.engines.release
- openraPackages_2019.mods.ca
- openraPackages_2019.mods.d2
- openraPackages_2019.mods.dr
- openraPackages_2019.mods.gen
- openraPackages_2019.mods.kknd
- openraPackages_2019.mods.mw
- openraPackages_2019.mods.ra2
- openraPackages_2019.mods.raclassic
- openraPackages_2019.mods.rv
- openraPackages_2019.mods.sp
- openraPackages_2019.mods.ss
- openraPackages_2019.mods.ura
- openraPackages_2019.mods.yr
- opl3bankeditor
- opn2bankeditor
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgf_graphics
- python310Packages.impacket
- python310Packages.impacket.dist
- python310Packages.ldap3
- python310Packages.ldap3.dist
- python310Packages.lsassy
- python310Packages.lsassy.dist
- python310Packages.masky
- python310Packages.masky.dist
- python310Packages.mip
- python310Packages.mip.dist
- python310Packages.ms-active-directory
- python310Packages.ms-active-directory.dist
- python310Packages.patator
- python310Packages.patator.dist
- python310Packages.pywerview
- python310Packages.pywerview.dist
- python310Packages.sectools
- python310Packages.sectools.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.slicer
- python310Packages.slicer.dist
- python311Packages.certipy-ad
- python311Packages.certipy-ad.dist
- python311Packages.impacket
- python311Packages.impacket.dist
- python311Packages.ldap3
- python311Packages.ldap3.dist
- python311Packages.ldapdomaindump
- python311Packages.ldapdomaindump.dist
- python311Packages.lsassy
- python311Packages.lsassy.dist
- python311Packages.masky
- python311Packages.masky.dist
- python311Packages.mip
- python311Packages.mip.dist
- python311Packages.mitmproxy
- python311Packages.mitmproxy.dist
- python311Packages.ms-active-directory
- python311Packages.ms-active-directory.dist
- python311Packages.patator
- python311Packages.patator.dist
- python311Packages.pywerview
- python311Packages.pywerview.dist
- python311Packages.sectools
- python311Packages.sectools.dist
- python311Packages.slicer
- python311Packages.slicer.dist
- qscreenshot
- rainloop-community
- rainloop-standard
- scowl
- smbmap
- smbmap.dist
- smbscan
- social-engineer-toolkit
- squeak
- stack
- subedit
- sumorobot-manager
- tinyscheme
- tlaps
- vaultenv
- vice
- wapiti
- wapiti.dist
