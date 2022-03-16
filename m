From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Wed, 16 Mar 2022 09:18:24 +0000
Message-ID: <155017.c1068902620@nixpkgs.nixlore.dev>
In-Reply-To: <155017@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017#issuecomment-1068902620
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Naming nitpick: is this about boot or about the network being considered online?

No, I don't think it has anything to do with being "online". The network setup (`network-interfaces-scripted.nix`) needs the interfaces to exist for configuring routes and addresses: this is part of `network.target`, not `network-online.target`.
