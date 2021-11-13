From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Sat, 13 Nov 2021 00:52:10 +0000
Message-ID: <145183.c967748214@nixpkgs.nixlore.dev>
In-Reply-To: <145183@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#issuecomment-967748214
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vaguely recall that when systemd doesn't recognize a directive it sometimes (?) logs this without the unit field, i.e. `journalctl -u systemd-networkd.service` would not find it. `journalctl | -i dhcp` might be worth a look?

Unfortunately, there's nothing in the logs that would indicate an invalid configuration file. On the other hand, there's also no message which says setting up the `DHCPServerStaticLease` worked.
