From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 3.1.103 -> 3.1.106
Date: Tue, 16 Mar 2021 02:51:53 +0000
Message-ID: <116494.c799903014@nixpkgs.nixlore.dev>
In-Reply-To: <116494@nixpkgs.nixlore.dev>
References: <116494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116494#issuecomment-799903014
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116494` at 1eb0d1e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- flexget <https://gist.github.com/a44a7f5b6e4a34df613c6ed9143c2bb1>
- python38Packages.APScheduler <https://gist.github.com/417d1c946a3024c2802bda82fb3c7a41>
- python38Packages.python-telegram-bot <https://gist.github.com/7ea355e02f7b37ff763d68eb76f1ad68>
- python39Packages.APScheduler <https://gist.github.com/fd987f960d449b8b40ce9c55a1826553>
- python39Packages.python-telegram-bot <https://gist.github.com/39bb849680ae5e60bd9385bdf49db110>
- vorta <https://gist.github.com/a5164a6081c433691e198be3792789b8>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/APScheduler/default.nix:65:3:
```
   |
65 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 116494` at 1eb0d1e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- flexget <https://gist.github.com/68d2b1e5cb361906cfac860904dcd1b5>
- python38Packages.APScheduler <https://gist.github.com/8609c30ccd15cc45d646c68df3e9e58d>
- python38Packages.python-telegram-bot <https://gist.github.com/218370322739473e8c04c113ebd6eddd>
- python39Packages.APScheduler <https://gist.github.com/d95c0de5da545d94d10b43684a0e313b>
- python39Packages.python-telegram-bot <https://gist.github.com/e6fb0cff19f3934fac6fcd33f9411e69>
- vorta <https://gist.github.com/e480b0c3c73db4bcc9014a853a7c3dad>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/APScheduler/default.nix:65:3:
```
   |
65 |   meta = with lib; {
   |   ^
```
