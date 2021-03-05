From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 14:53:15 +0000
Message-ID: <115189.c791468555@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#issuecomment-791468555
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115189` at ec97688d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- mirage-im <https://gist.github.com/c02e4e6bce2fe6014e66102e73a4b9e5>
- python37Packages.hsluv <https://gist.github.com/0c7bba082bf5de9f79b982da98431aec>
- python37Packages.plyer <https://gist.github.com/8b57f328c473350f38a00291885f0fb0>
- python37Packages.watchgod <https://gist.github.com/1d0323ba630f84c17858f97e1deaac9a>
- python38Packages.hsluv <https://gist.github.com/ac865de06a57f93cfcb018105d1a637e>
- python38Packages.plyer <https://gist.github.com/7de9c9f954430cbce92af10f6aa499f7>
- python38Packages.watchgod <https://gist.github.com/6e595dbb6ca3f9bf0e58d4b2b35a8b26>
- python39Packages.hsluv <https://gist.github.com/ac5e21c2b6bf3939e967825f4fcfbfdb>
- python39Packages.plyer <https://gist.github.com/1483b794b1f5196fa5cab1f31cece622>
- python39Packages.watchgod <https://gist.github.com/2050893fc2f93144d6177ebf1b1faba7>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/mirage/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `qttools`.
Near pkgs/applications/networking/instant-messengers/mirage/default.nix:3:55:
```
  |
3 | , qtbase, qtquickcontrols2, qtkeychain, qtmultimedia, qttools, qtgraphicaleffects
  |                                                       ^
```
--------

Result of `nixpkgs-review pr 115189` at ec97688d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- mirage-im <https://gist.github.com/047606e4c5905368ca89c91bd5b51bb1>
- python37Packages.hsluv <https://gist.github.com/92c24160e4a976d4675b2840ea32905d>
- python37Packages.plyer <https://gist.github.com/8639a84ebba65357c46a26798a3dc763>
- python37Packages.watchgod <https://gist.github.com/6aac380508802955a98c588b169ea1d2>
- python38Packages.hsluv <https://gist.github.com/d893ef4904df78953c314de2d52fd51f>
- python38Packages.plyer <https://gist.github.com/b47406439186c66933d1988178c7b2f0>
- python38Packages.watchgod <https://gist.github.com/9bfc0bfb1be75eb92888bb066a29b9ad>
- python39Packages.hsluv <https://gist.github.com/2e1e87d78a3ae7ba1c371e946407207f>
- python39Packages.plyer <https://gist.github.com/1fc24b4ea516e6ed4b6b457141463be3>
- python39Packages.watchgod <https://gist.github.com/7977b87e05d834470849568913d5a7e8>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/mirage/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `qttools`.
Near pkgs/applications/networking/instant-messengers/mirage/default.nix:3:55:
```
  |
3 | , qtbase, qtquickcontrols2, qtkeychain, qtmultimedia, qttools, qtgraphicaleffects
  |                                                       ^
```
