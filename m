From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.3 -> 1.0.4
Date: Mon, 19 Jun 2023 18:40:40 +0000
Message-ID: <238612.c1597608648@nixpkgs.nixlore.dev>
In-Reply-To: <238612@nixpkgs.nixlore.dev>
References: <238612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238612#issuecomment-1597608648
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, hmm. 
```nix
      channels.unstable.xivlauncher.override
        {
          steam-run = (channels.unstable.steam.override
            {
              extraPkgs = pkgs: [ pkgs.gamemode.lib pkgs.libunwind ];
            }
          ).run;
        }
```
is what I use.
(gamemode still doesnt work, this only fixes one issue in that realm)
