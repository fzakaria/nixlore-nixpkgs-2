From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.16 -> 9.18.17
Date: Fri, 28 Jul 2023 21:12:41 +0000
Message-ID: <245921.c1656340429@nixpkgs.nixlore.dev>
In-Reply-To: <245921@nixpkgs.nixlore.dev>
References: <245921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245921#issuecomment-1656340429
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245921` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  49 packages failed to build:

- acme-sh
- asn
- autofs5
- bashSnippets
- blueberry
- check-wmiplus
- checkSSLCert
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapp
- cinnamon.xapp.dev
- cinnamon.xreader
- cinnamon.xviewer
- dwm-status
- freeipa
- hw-probe
- hypnotix
- inxi
- lightdm-slick-greeter
- monitoring-plugins
- nmapsi4
- python310Packages.django-scim2
- python310Packages.django-scim2.dist
- python310Packages.xapp
- python311Packages.django-scim2
- python311Packages.django-scim2.dist
- python311Packages.xapp
- sssd
- sticky
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- testssl
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- wsl-vpnkit
- xed-editor
- xplayer

  7 packages built:

- bind
- bind.dev
- dig (bind.dnsutils ,dig.dev ,dig.dnsutils ,dig.host ,dig.lib ,dig.man ,dnsutils ,dnsutils.dev ,dnsutils.dnsutils ,dnsutils.host ,dnsutils.lib ,dnsutils.man)
- host (bind.host ,host.dev ,host.dnsutils ,host.host ,host.lib ,host.man)
- bind.lib
- bind.man
- gnome.gnome-nettool
