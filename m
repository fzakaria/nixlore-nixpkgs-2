From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Thu, 12 Mar 2026 15:41:34 +0000
Message-ID: <216025.c4047797691@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4047797691
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow really cool, I totally missed that this RFC existed. I blogged about a similar solution I landed on: https://bou.ke/blog/nixos-containers/ although in my case I declare the containers but deploy them imperatively

Would love to see something like this land in NixOS. For the 'autostart' command in python-nixos-spawn you could instead declare the `systemd-nspawn@<containername>.service` with a drop-in, that's what I do in my module: https://github.com/bouk/nixos-containers/blob/b39812910d2f9eac8d8d4d7319f6da56713c1968/modules/host.nix#L46-L63
