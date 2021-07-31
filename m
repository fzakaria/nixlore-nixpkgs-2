From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed nixos/uptimed: switch to /var/lib/ and fix perms
Date: Sat, 31 Jul 2021 13:26:19 +0000
Message-ID: <131020.c890348668@nixpkgs.nixlore.dev>
In-Reply-To: <131020@nixpkgs.nixlore.dev>
References: <131020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131020#issuecomment-890348668
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you build/test the manual?

yes 
```
nix-build nixos/release.nix -A manual.x86_64-linux
xdg-open ./result/share/doc/nixos/release-notes.html
```

![screenshot_2021-07-31_16-23-48_819765840](https://user-images.githubusercontent.com/56650223/127741286-5b88adf2-9b7d-4328-9bab-25f444ce6640.png)
