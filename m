From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpacpi-bat: 3.1 -> 3.2
Date: Sun, 27 Aug 2023 18:10:45 +0000
Message-ID: <251283.c1694728743@nixpkgs.nixlore.dev>
In-Reply-To: <251283@nixpkgs.nixlore.dev>
References: <251283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251283#issuecomment-1694728743
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. Looks good to me.

```
[nixos@nixos:~/nixpkgs]$ nix-build . -A pkgs.tpacpi-bat
/nix/store/s2l4lgpl750q0v9f34159cm2pi9nsawv-tpacpi-bat-3.2
 
[nixos@nixos:~/nixpkgs]$ sudo ./result/bin/tpacpi-bat -g ST 1
39 (relative percent)
 
[nixos@nixos:~/nixpkgs]$ sudo ./result/bin/tpacpi-bat -g SP 1
80 (relative percent)
 
[nixos@nixos:~/nixpkgs]$ sudo ./result/bin/tpacpi-bat -s ST 1 38
 
[nixos@nixos:~/nixpkgs]$ sudo ./result/bin/tpacpi-bat -g ST 1
38 (relative percent)
```
