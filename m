From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma broke after recent updates on unstable channel
Date: Tue, 18 Aug 2020 21:23:16 +0000
Message-ID: <95636.c675727597@nixpkgs.nixlore.dev>
In-Reply-To: <95636@nixpkgs.nixlore.dev>
References: <95636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95636#issuecomment-675727597
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 30 minutes into rebuild with it readded, will report if it works :)

Just a recommendation, not sure if it will be helpful to you specifically, but the time to rebuild should be relatively short, and it could be even shorter if you test via running the nixos test interactively
```
nix-build nixos/tests/plasma5.nix -A driver
./result/bin/nixos-run-vms
```
