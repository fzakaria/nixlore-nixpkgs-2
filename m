From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.18.2
Date: Wed, 31 Mar 2021 15:32:18 +0000
Message-ID: <118147.c811159735@nixpkgs.nixlore.dev>
In-Reply-To: <118147@nixpkgs.nixlore.dev>
References: <118147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118147#issuecomment-811159735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot update zigbee2mqtt at this time, because the resulting derivation exceeds 5 MB and results in an overflow in nix.

https://github.com/NixOS/nixpkgs/pull/114896
https://github.com/svanderburg/node2nix/issues/46
