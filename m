From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fcitx5-*: update to 5.1.0
Date: Fri, 18 Aug 2023 10:40:06 +0000
Message-ID: <249922.r1584325806@nixpkgs.nixlore.dev>
In-Reply-To: <249922@nixpkgs.nixlore.dev>
References: <249922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249922#pullrequestreview-1584325806
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
> nix build --impure --expr 'with (builtins.getFlake "/home/vonfry/repos/nixpkgs").outputs.legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-rime ]; }'
> ./result/bin/fcitx5 -rd
```
It is worked for me. 你好！

`nix build '.#nixosTests.fcitx5'` passed as well.

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>
