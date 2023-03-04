From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireshark: format, 4.0.3 -> 4.0.4 and add missing dependencies.
Date: Sat, 04 Mar 2023 17:20:38 +0000
Message-ID: <219480.c1454811191@nixpkgs.nixlore.dev>
In-Reply-To: <219480@nixpkgs.nixlore.dev>
References: <219480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219480#issuecomment-1454811191
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the closure size before/after?
```
nix path-info -Sh github:nixos/nixpkgs/master#wireshark-qt
/nix/store/axi79fd42lv3xwrilgg0ka5x96ird9hv-wireshark-qt-4.0.3	647.4M

nix path-info -Sh .#wireshark-qt
/nix/store/phyg66mlmpr63y1n7zyj3mw3d5jlh43y-wireshark-qt-4.0.4	671.5M
```
