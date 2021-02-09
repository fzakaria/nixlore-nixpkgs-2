From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 1.0.0 -> 1.0.1
Date: Tue, 09 Feb 2021 08:57:33 +0000
Message-ID: <112487.c775777644@nixpkgs.nixlore.dev>
In-Reply-To: <112487@nixpkgs.nixlore.dev>
References: <112487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112487#issuecomment-775777644
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112487` at 068cdfea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  6 packages built:

- clight <https://gist.github.com/a93b2b00790cfe5e72cef3316b7ebd03>
- clightd <https://gist.github.com/6cd087a60154528a01094ac92ef33ceb>
- ddcui <https://gist.github.com/606ad2609bcaf0e99c4784dcd2148b5d>
- ddcutil <https://gist.github.com/bc91d19c158141b9617c9408e0973ef7>
- enlightenment.enlightenment <https://gist.github.com/8fc903d0ee4e584d285b47b958e61177>
- libsForQt5.powerdevil <https://gist.github.com/8680b96c5f71b2260445d642246a9d16> (libsForQt515.powerdevil ,plasma5Packages.powerdevil)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ddcutil/default.nix:24:5:
```
   |
24 |     license     = licenses.gpl2;
   |     ^
```
