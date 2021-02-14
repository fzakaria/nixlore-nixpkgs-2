From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.10 -> 1.12
Date: Sun, 14 Feb 2021 12:52:07 +0000
Message-ID: <113115.c778773711@nixpkgs.nixlore.dev>
In-Reply-To: <113115@nixpkgs.nixlore.dev>
References: <113115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113115#issuecomment-778773711
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113115` at c14c378b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- automysqlbackup <https://gist.github.com/42e8182243759491d767f660ed356d75>
- gsmartcontrol <https://gist.github.com/02b944d094dbd373dbfff95c3258e99b>
- logrotate <https://gist.github.com/e5cba3631f946516f2abc1d08b71c9e6>
- mailutils <https://gist.github.com/397641591ed19d54fe96a58c78490647>
- smartmontools <https://gist.github.com/d1605c9d5bc79ee18b35d95d60582844>
- tlp <https://gist.github.com/b127d8c37ff4d324130a2e61c633c580>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/mailutils/default.nix:32:5:
```
   |
32 |     ./fix-build-mb-len-max.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/mailutils/default.nix:33:5:
```
   |
33 |     ./path-to-cat.patch
   |     ^
```
