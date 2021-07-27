From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta: wifi interface showing up as eth0 since a recent nixos-unstable update
Date: Tue, 27 Jul 2021 21:42:01 +0000
Message-ID: <110898.c887853874@nixpkgs.nixlore.dev>
In-Reply-To: <110898@nixpkgs.nixlore.dev>
References: <110898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110898#issuecomment-887853874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$(nix-build -E 'with (import <nixpkgs>{}); inxi.override { withRecommends = true; }')/bin/inxi -Nxx
```
