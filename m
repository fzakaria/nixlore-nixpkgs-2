From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager.nix: move it from networking to services
Date: Sat, 10 Dec 2022 19:28:26 +0000
Message-ID: <205181.c1345367908@nixpkgs.nixlore.dev>
In-Reply-To: <205181@nixpkgs.nixlore.dev>
References: <205181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205181#issuecomment-1345367908
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...why?

Because it makes few to no sense (semantically speaking) to put `networkManager` as a subkey of `networking`.

Network Manager, as the name says, is a network management tool; it isn't something necessary to configure a network - like NAT, hardware interfaces' bonding, IPv6 support...

Indeed, the same happened with the configuration tool called [Connman](https://github.com/atorres1985-contrib/nixpkgs/blob/470e6fd1cd2fd9ba0c5f2c2f63b1004a3200fbde/nixos/modules/services/networking/connman.nix#L18). Why shouldn't we strive for consistency?
