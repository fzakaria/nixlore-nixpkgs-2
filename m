From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Wed, 17 Sep 2025 10:18:05 +0000
Message-ID: <231038.c3302317644@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-3302317644
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sep 17 12:16:08 nb-01 NetworkManager[81605]: Plugin /nix/store/gnrqdxfgq7yhzbfc9rbldfwl77lsjmkq-NetworkManager-fortisslvpn-gnome-1.4.0/lib/pppd/2.5.2/nm-fortisslvpn-pppd-plugin.so loaded.
Sep 17 12:16:08 nb-01 kernel: PPP generic driver version 2.4.2
Sep 17 12:16:08 nb-01 pppd[81605]: pppd 2.5.2 started by root, uid 0
Sep 17 12:16:08 nb-01 pppd[81605]: Using interface ppp0
Sep 17 12:16:08 nb-01 NetworkManager[81605]: Using interface ppp0
Sep 17 12:16:08 nb-01 NetworkManager[81605]: Connect: ppp0 <--> /dev/pts/2
Sep 17 12:16:08 nb-01 pppd[81605]: Connect: ppp0 <--> /dev/pts/2
Sep 17 12:16:08 nb-01 NetworkManager[81605]: {/tmp/.UN3PC3} {/tmp}
Sep 17 12:16:08 nb-01 NetworkManager[81605]: {/tmp/.UN3PC3} {.UN3PC3}
Sep 17 12:16:08 nb-01 kernel: PPP BSD Compression module registered
Sep 17 12:16:08 nb-01 kernel: PPP Deflate Compression module registered
Sep 17 12:16:08 nb-01 NetworkManager[81593]: INFO:   Got addresses: [XXXXXXXX], ns [0.0.0.0, 0.0.0.0]
Sep 17 12:16:08 nb-01 NetworkManager[81593]: INFO:   Negotiation complete.
Sep 17 12:16:08 nb-01 pppd[81605]: local  IP address XXXXXX
Sep 17 12:16:08 nb-01 NetworkManager[81605]: local  IP address XXXXXXXX
Sep 17 12:16:08 nb-01 NetworkManager[81605]: remote IP address XXXXXXXX
Sep 17 12:16:08 nb-01 pppd[81605]: remote IP address XXXXXXXX
Sep 17 12:16:08 nb-01 pppd[81605]: Can't execute /etc/ppp/ip-up: Permission denied
Sep 17 12:16:08 nb-01 NetworkManager[81605]: Can't execute /etc/ppp/ip-up: Permission denied
```
The route exists for the ppp0 interface
