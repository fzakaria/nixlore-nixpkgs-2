From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: fix build on machines where glibc does not provide L1 cache size
Date: Sat, 19 Mar 2022 12:39:22 +0000
Message-ID: <163854.c1073002865@nixpkgs.nixlore.dev>
In-Reply-To: <163854@nixpkgs.nixlore.dev>
References: <163854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163854#issuecomment-1073002865
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163854` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  31 packages failed to build:

- acme-sh
- autofs5
- bashSnippets
- bind
- blueberry
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xreader
- cinnamon.xviewer
- dig (dnsutils)
- dwm-status
- host
- inxi
- monitoring-plugins
- nmapsi4
- python310Packages.xapp
- python39Packages.xapp
- sssd
- tests.trivial-builders.references
- testssl
- twa
- xed-editor
- xplayer
