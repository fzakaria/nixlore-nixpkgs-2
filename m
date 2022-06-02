From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add networking.interfaces.<name>.ipv[46].routes.type
Date: Thu, 02 Jun 2022 18:21:46 +0000
Message-ID: <175743.c1145175812@nixpkgs.nixlore.dev>
In-Reply-To: <175743@nixpkgs.nixlore.dev>
References: <175743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175743#issuecomment-1145175812
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turned out to be an easy fix.  There's a `Type=` field in the `systemd.network` config with the same semantics.

Ready for review again.
