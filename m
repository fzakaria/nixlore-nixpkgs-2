From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] bind: 9.18.8 -> 9.18.9
Date: Sat, 28 Jan 2023 17:01:52 +0000
Message-ID: <207666.r1273972734@nixpkgs.nixlore.dev>
In-Reply-To: <207666@nixpkgs.nixlore.dev>
References: <207666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207666#pullrequestreview-1273972734
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog looks fine for a backport, `bind.passthru.tests` succeed and nixpgs-review is happy on x86_64.

Result of `nixpkgs-review pr 207666` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cinnamon.xapps

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  38 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- blueberry
- check-wmiplus
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.nemo
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapp
- cinnamon.xreader
- cinnamon.xviewer
- dig (dnsutils)
- dwm-status
- gnome.gnome-nettool
- host
- hw-probe
- hypnotix
- inxi
- monitoring-plugins
- nmapsi4
- python310Packages.xapp
- python39Packages.xapp
- sssd
- sticky
- tests.testers.nixosTest-example
- testssl
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- xed-editor
- xplayer

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
