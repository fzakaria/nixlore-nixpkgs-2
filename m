From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram client (tdesktop) shows most text in monospace
Date: Sat, 10 Jul 2021 19:53:33 +0000
Message-ID: <129733.c877695111@nixpkgs.nixlore.dev>
In-Reply-To: <129733@nixpkgs.nixlore.dev>
References: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733#issuecomment-877695111
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a working nixos-unstable rev 

clone nixpkgs to ~/nixpkgs
```
git checkout 7229e6d646c
sudo nixos-rebuild switch -I nixpkgs=$HOME/nixpkgs
```
-I also works with home-manager
