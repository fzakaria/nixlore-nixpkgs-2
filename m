From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Tue, 08 Aug 2023 21:38:43 +0000
Message-ID: <229627.r1568280510@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#pullrequestreview-1568280510
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The new system rules do not work, as no `system-fw.json` is present at `/etc/opensnitchd/system-fw.json`. Though I am unsure whether this is deemed important for the nixos use-case.
2. The used firewall in `services.opensnitch.settings.Firewall` should be set according to `networking.nftables.enable` to either `"iptables"` or `"nftables"`.
