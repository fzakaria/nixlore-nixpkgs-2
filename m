From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 1.8-850 -> 1.8-880
Date: Thu, 06 Jan 2022 11:38:41 +0000
Message-ID: <152251.c1006507925@nixpkgs.nixlore.dev>
In-Reply-To: <152251@nixpkgs.nixlore.dev>
References: <152251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152251#issuecomment-1006507925
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are already identical to: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/roon-server.nix

There is something else. I also tried to allow all TCP and UDP ports with this and no success:
```nix
    networking.firewall.allowedTCPPortRanges = [ { from = 0; to = 65353; } ];
    networking.firewall.allowedUDPPortRanges = [ { from = 0; to = 65353; } ];
```
