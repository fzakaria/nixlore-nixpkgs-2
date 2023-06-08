From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Thu, 08 Jun 2023 05:00:45 +0000
Message-ID: <209068.c1581893416@nixpkgs.nixlore.dev>
In-Reply-To: <209068@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#issuecomment-1581893416
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @CRTified  I think this pr is ok, any other blocker now? I use dhcp with adguardhome now via:
```nix
systemd.services.adguardhome.serviceConfig.AmbientCapabilities = [ "CAP_NET_RAW" ];
```
