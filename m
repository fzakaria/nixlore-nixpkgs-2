From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/steam-fhs: add gnome2.pango
Date: Tue, 01 Feb 2022 00:58:25 +0000
Message-ID: <157620.c1026367489@nixpkgs.nixlore.dev>
In-Reply-To: <157620@nixpkgs.nixlore.dev>
References: <157620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157620#issuecomment-1026367489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tgharib can you test with:
```
NIX_PATH=nixpkgs=https://github.com/jonringer/nixpkgs/archive/refs/heads/fix-dota.tar.gz nix-shell -p steam --run steam
```
