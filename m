From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.1 -> 3.2.2
Date: Wed, 24 Feb 2021 14:50:00 +0000
Message-ID: <114242.c785128675@nixpkgs.nixlore.dev>
In-Reply-To: <114242@nixpkgs.nixlore.dev>
References: <114242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114242#issuecomment-785128675
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114242` at f4a724e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built:

- gomuks <https://gist.github.com/cdfd77bad7d59783d5a7f9faaacdf8b4>
- matrixcli <https://gist.github.com/04c1fee539812748bdc983e13d126def>
- mautrix-whatsapp <https://gist.github.com/91c52c5c5056b4775b8eb548af25f79f>
- mirage-im <https://gist.github.com/acd8f2b02325f2f89226819664527ddf>
- mtxclient <https://gist.github.com/70d8e1829b717438bb6296e2cc5094a6>
- neochat <https://gist.github.com/f25f539e838118ba0641ae637cc7afdb>
- nheko <https://gist.github.com/bfd2d7cb3bf6768e79d92d33e1d99e06>
- olm <https://gist.github.com/3725aa7aeae8516b97435e877b8852ba>
- pantalaimon <https://gist.github.com/3504f9673be1b4c480bca0f4bf40e0a7>
- purple-matrix <https://gist.github.com/30817650d0f4c5bb90748dc8fabd6a46>
- python37Packages.matrix-nio <https://gist.github.com/86ce93d7d028ae5ef76eb24593c43e41>
- python37Packages.python-olm <https://gist.github.com/2b6b1f7a258447ce1e4ce1c61ad961c0>
- python38Packages.matrix-nio <https://gist.github.com/f5c468e95603dc4ab09b9ec2356497cc>
- python38Packages.python-olm <https://gist.github.com/94bd9cd949937faba3b0ea1edfb02c93>
- python39Packages.matrix-nio <https://gist.github.com/1511939acdf528ef8f9e7cd0697854ef>
- python39Packages.python-olm <https://gist.github.com/fcdc8bb9eb6b28b0baba5f6ca228d316>
- weechatScripts.weechat-matrix <https://gist.github.com/d04bbf361ce0a2ce60bbcf2bf3353a4d>
- weechatScripts.weechat-matrix-bridge <https://gist.github.com/ae31e20dfd16666a8c4b7d32d46b4260>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/olm/default.nix:16:3:
```
   |
16 |   meta = {
   |   ^
```
