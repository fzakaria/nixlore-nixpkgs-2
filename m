From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] fcitx5-*: update to 5.1.0
Date: Sun, 20 Aug 2023 19:09:04 +0000
Message-ID: <249922.r1585951266@nixpkgs.nixlore.dev>
In-Reply-To: <249922@nixpkgs.nixlore.dev>
References: <249922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249922#pullrequestreview-1585951266
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
> nix build --impure --expr 'with (builtins.getFlake "/home/elnu/Projects/nixpkgs").outputs.legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-anthy ]; }'
> ./result/bin/fcitx5 -rd
```

LGTM

Reviewed-by: ElnuDev <ElnuDev@users.noreply.github.com>
