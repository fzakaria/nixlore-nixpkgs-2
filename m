From: "justin-gerhardt" <justin-gerhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-*: pass in overridden libpcap in all-packages.nix
Date: Wed, 02 Sep 2020 08:22:49 +0000
Message-ID: <96950.c685438650@nixpkgs.nixlore.dev>
In-Reply-To: <96950@nixpkgs.nixlore.dev>
References: <96950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96950#issuecomment-685438650
X-GitHub-Login: justin-gerhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the root issue is the bluez occasionally errors on build per https://github.com/NixOS/nixpkgs/issues/91011. As far as I can tell this is nothing specifically to do with wireshare itself. If bluez is to be removed as a dependency it doesn't really make sense to do that to the cli version for wireshark but not the QT version. Personally, given the 9 out of 1000 failure rate I don't think this is warrented.
