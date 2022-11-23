From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-unifi-poller-exporter: fix executable name in systemd
Date: Wed, 23 Nov 2022 17:39:10 +0000
Message-ID: <202563.c1325438491@nixpkgs.nixlore.dev>
In-Reply-To: <202563@nixpkgs.nixlore.dev>
References: <202563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202563#issuecomment-1325438491
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff This PR would fix up the nixos module after NixOS/nixpkgs#202030... I don't understand why the test wouldn't have highlighted this issue before the other merge?  Do you have any thoughts?

https://github.com/NixOS/nixpkgs/blob/58930f0b7f3171d398fbc7b297ff0a8eb18de537/nixos/tests/prometheus-exporters.nix#L1247-L1258
