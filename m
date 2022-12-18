From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: Add `openFirewall` option
Date: Sun, 18 Dec 2022 09:41:11 +0000
Message-ID: <206088.c1356759128@nixpkgs.nixlore.dev>
In-Reply-To: <206088@nixpkgs.nixlore.dev>
References: <206088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206088#issuecomment-1356759128
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MinerSebas required this firewall rules:
```
  iptables -t filter -A INPUT -p igmp -m state --state NEW -m pkttype --pkt-type multicast -d 239.255.255.250 -j ACCEPT
```
