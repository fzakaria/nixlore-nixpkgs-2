From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta: wifi interface showing up as eth0 since a recent nixos-unstable update
Date: Tue, 27 Jul 2021 21:12:46 +0000
Message-ID: <110898.c887838571@nixpkgs.nixlore.dev>
In-Reply-To: <110898@nixpkgs.nixlore.dev>
References: <110898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110898#issuecomment-887838571
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

send the output of
```
nix-shell -E 'with (import <nixpkgs>{}); inxi.override { withRecommends = true; }' --run 'inxi -Nxx'
```
and dmesg
