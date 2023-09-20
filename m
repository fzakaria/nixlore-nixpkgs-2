From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update in 23.11 broke mono font
Date: Wed, 20 Sep 2023 05:49:43 +0000
Message-ID: <255492.c1727011911@nixpkgs.nixlore.dev>
In-Reply-To: <255492@nixpkgs.nixlore.dev>
References: <255492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255492#issuecomment-1727011911
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build .#checks.broken
eog result/alacritty.png
```
![alacritty](https://github.com/NixOS/nixpkgs/assets/12160/ef7f1ad7-97cb-4803-bb17-34355bb6b147)

those vms do use paths from your store, maybe your store is corrupt ?
try `nix store verify --all`
