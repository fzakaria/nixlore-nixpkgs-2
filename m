From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: black screen with Proton and NVIDIA in some games
Date: Thu, 04 Aug 2022 05:09:20 +0000
Message-ID: <184963.c1204766155@nixpkgs.nixlore.dev>
In-Reply-To: <184963@nixpkgs.nixlore.dev>
References: <184963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184963#issuecomment-1204766155
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should fix your issue https://github.com/NixOS/nixpkgs/pull/184842

Indeed, works like a charm, thanks.

```
git clone nixpkgs
export NIXPKGS_ALLOW_UNFREE=1
nix-build -A steam
result/bin/steam
```
