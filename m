From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables module: absorb into firewall module, rename ruleset options
Date: Thu, 18 Jan 2024 14:13:00 +0000
Message-ID: <161428.c1898556592@nixpkgs.nixlore.dev>
In-Reply-To: <161428@nixpkgs.nixlore.dev>
References: <161428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161428#issuecomment-1898556592
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the default for `networking.nftables.enable` is still `false` and therefore `nixos/modules/services/networking/firewall-iptables.nix` used as implementation instead of `nixos/modules/services/networking/firewall-nftables.nix`

Yep, they are the same thing on the kernel side, the difference between these modules is a frontend used to talk to the kernel.
