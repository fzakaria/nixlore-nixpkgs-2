From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.2
Date: Tue, 02 Mar 2021 13:10:43 +0000
Message-ID: <114833.c788897736@nixpkgs.nixlore.dev>
In-Reply-To: <114833@nixpkgs.nixlore.dev>
References: <114833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114833#issuecomment-788897736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114833` at ce5ba057 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- noto-fonts-emoji <https://gist.github.com/fb9b95574689dade17166c4593682766>
- python37Packages.afdko <https://gist.github.com/47405a004097bc47f05967814c98876c>
- python37Packages.nototools <https://gist.github.com/be89a9792d8bf68fd1703f9e27c2fd5e>
- python38Packages.afdko <https://gist.github.com/0bd73a68bb6cd4a1144005b4c3814f5a>
- python38Packages.nototools <https://gist.github.com/5fffa9f7b99f177b645997832cc89e57>
- python39Packages.afdko <https://gist.github.com/6a5090f4611461506dc90ddffc4338eb>
- python39Packages.nototools <https://gist.github.com/d48a4b13144780b2ca3bdc405651c4e2>

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/afdko/default.nix:1:72:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, python
  |                                                                        ^
```
