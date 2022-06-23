From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/resolvconf: allow different implementations
Date: Thu, 23 Jun 2022 09:46:57 +0000
Message-ID: <166308.c1164192410@nixpkgs.nixlore.dev>
In-Reply-To: <166308@nixpkgs.nixlore.dev>
References: <166308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166308#issuecomment-1164192410
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I tested dhcpcd and systemd-resolved in a clean VM with your PR. All is looking good! systemd-resolved gets the DNS servers from dhcpcd and uses them :+1: 

No additional configuration needed as well. I at first defined `networking.resolvconf.package` myself, but that errored obviously, as your PR defines it in systemd-resolved as well :+1:
