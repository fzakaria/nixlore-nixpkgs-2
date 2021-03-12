From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.importlib-resources: 3.3.1 -> 5.1.2
Date: Fri, 12 Mar 2021 21:23:45 +0000
Message-ID: <116090.c797763463@nixpkgs.nixlore.dev>
In-Reply-To: <116090@nixpkgs.nixlore.dev>
References: <116090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116090#issuecomment-797763463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116090` at 29a65852 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build (new failures):

- glasgow <https://gist.github.com/79ee228d4c908c1a6e144c4547a8245f> (python38Packages.glasgow)
- python38Packages.nmigen <https://gist.github.com/4c5c03d92bda06c782b4d6dda4520d1d>
- python38Packages.nmigen-boards <https://gist.github.com/4fa490fca23f52189201ec845f9c45e9>
- python38Packages.nmigen-soc <https://gist.github.com/c782d465a46366234757a5a1cc8d0bb7>
- pythonIRClib <https://gist.github.com/e4f2f5548b04388582d5777c8e4649e7>

  15 packages built successfully:

- maestral <https://gist.github.com/7e5ef3b2fa541f0918af9f4fcec619d0> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/aa67dfc856c9c0e9d6b525f0f0dc6ecf>
- mailman
- matrix-synapse <https://gist.github.com/f52128a68396530053e8e625dd98b2c3>
- mycli <https://gist.github.com/7422d81ffc55334b7f6d7955bda512b6>
- python38Packages.desktop-notifier <https://gist.github.com/cd53f66a7a41083e1bf79110a28ed305>
- python38Packages.importlib-resources <https://gist.github.com/f8c5fa8cc4447b1d745902001a45421f>
- python38Packages.mailman <https://gist.github.com/b598718a592e9cbdd8c0ed9b286dd6df>
- python38Packages.mailman-hyperkitty <https://gist.github.com/d18743ca7e8b57ebbe90daba5e4a98f0>
- python38Packages.pysaml2 <https://gist.github.com/8f189dd5640fcb7a4bc680c5efbeb9c8>
- python39Packages.importlib-resources <https://gist.github.com/850523122b90255a63e81eec54d2acc3>
- python39Packages.mailman <https://gist.github.com/72a4d471e9c84a262baf79affba2594d>
- python39Packages.mailman-hyperkitty <https://gist.github.com/9c65c585f9fb71c64cd139f30383caf9>
- python39Packages.pysaml2 <https://gist.github.com/93a75e85608f58f226145fcb7ae240ef>
- qutebrowser <https://gist.github.com/c66cebcfefb927c3e6f7eae77377d38a>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/importlib-resources/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
