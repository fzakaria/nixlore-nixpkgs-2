From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sun, 11 Dec 2022 00:18:55 +0000
Message-ID: <205543.c1345416027@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345416027
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'd propose testing it by removing networkmanager-openconnect from networking.networkmanager.plugins in nixos/modules/services/networking/networkmanager.nix on the master/nixos-unstable branch, and adding the xdg-open-enabled version from the PR branch in with the same configuration option. This way, you should be able avoid rebuilding the entirety of GNOME/KDE.

Thanks, this is something I have been stuggling with for a while (how to rebuild a test instance of NetworkManager-openconnect without rebuilding all of GNOME..........). Let me run this test and post back (wanted to do this for a while now). Will reach out to you on Matrix if I have any further questions related to test setup.
