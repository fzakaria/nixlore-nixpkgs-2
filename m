From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.defcon: 0.7.2 -> 0.8.0
Date: Tue, 09 Mar 2021 11:24:53 +0000
Message-ID: <115503.c793745504@nixpkgs.nixlore.dev>
In-Reply-To: <115503@nixpkgs.nixlore.dev>
References: <115503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115503#issuecomment-793745504
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115503` at 1cca761f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- noto-fonts-emoji <https://gist.github.com/a833614c714198c93944abc3379d64de>
- python38Packages.afdko <https://gist.github.com/8a8608ff74d36b8c2a9830053c334471>
- python38Packages.booleanoperations <https://gist.github.com/7031351f1da6c0eeb368357a4fb0fe0e>
- python38Packages.defcon <https://gist.github.com/1042da10026911250795c8d66c0fee12>
- python38Packages.fontparts <https://gist.github.com/1999267b8da67fae3f270e1dd2cd89d0>
- python38Packages.mutatormath <https://gist.github.com/3aba51de7a01ec3cb511ab8981b2e65f>
- python38Packages.nototools <https://gist.github.com/3286a2c5ee2986084a2bd12c3a0950dc>
- python38Packages.ufoprocessor <https://gist.github.com/f7f3d850a111eaf69bafdbc923eae168>
- python39Packages.booleanoperations <https://gist.github.com/aba7fb76dcf0a5333ac8292d36c80680>
- python39Packages.defcon <https://gist.github.com/9f0ef8969ef645278ca525da3d2608e0>
- python39Packages.fontparts <https://gist.github.com/78f534a4785854684cd1c898fe42d598>
- python39Packages.mutatormath <https://gist.github.com/f9cd34f4887312e42d59120cc349a867>
- python39Packages.ufoprocessor <https://gist.github.com/702b450a25d0257d0be42afc5eaec089>

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/defcon/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, pythonOlder
  |                                       ^
```
