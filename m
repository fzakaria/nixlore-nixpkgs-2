From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.10 -> 1.12
Date: Sun, 14 Feb 2021 12:50:27 +0000
Message-ID: <113115.c778773495@nixpkgs.nixlore.dev>
In-Reply-To: <113115@nixpkgs.nixlore.dev>
References: <113115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113115#issuecomment-778773495
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113115` at c14c378b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- automysqlbackup <https://gist.github.com/b81ab56afccadf84b687bb830eff8f64>
- gsmartcontrol <https://gist.github.com/3fb0c59f9b68a7fd25c349b218313af0>
- logrotate <https://gist.github.com/88f352c9eca0fcaf948d4432457daf44>
- mailutils <https://gist.github.com/b7df52042598cf3c3dd8bd31331ec7e9>
- smartmontools <https://gist.github.com/eec87ce3e27ff583b8175fc65e720877>
- tlp <https://gist.github.com/20b5355c21294dfdf987b2b27dcffa83>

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
