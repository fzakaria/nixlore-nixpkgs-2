From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.hdmedians: 0.14.1 -> 0.14.2
Date: Tue, 02 Mar 2021 18:47:25 +0000
Message-ID: <114868.c789130101@nixpkgs.nixlore.dev>
In-Reply-To: <114868@nixpkgs.nixlore.dev>
References: <114868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114868#issuecomment-789130101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114868` at f6669640 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.scikit-bio <https://gist.github.com/0ecc615e5087418c72483c526da827bd>
- python38Packages.scikit-bio <https://gist.github.com/3eb249889fe57ac892cd9dab60c08f7c>
- python39Packages.scikit-bio <https://gist.github.com/7fd12d024dc03d4c63ad7b29bfdd82fc>

  3 packages built:

- python37Packages.hdmedians <https://gist.github.com/243bff70aa92c611c028eb669216af7c>
- python38Packages.hdmedians <https://gist.github.com/85baba3620bada1d1adac308a736c76c>
- python39Packages.hdmedians <https://gist.github.com/9cdbe23f5826d95d628f5ef425a95c44>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/hdmedians/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
