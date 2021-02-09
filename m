From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: 0.9.6 -> 0.9.7
Date: Tue, 09 Feb 2021 20:50:19 +0000
Message-ID: <112548.c776235229@nixpkgs.nixlore.dev>
In-Reply-To: <112548@nixpkgs.nixlore.dev>
References: <112548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112548#issuecomment-776235229
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the build report from my bot, which appeared to crash when posting for some reason related to the github API:

------------------
Result of `nixpkgs-review pr 112548` at 08c00e8e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- scribusUnstable <https://gist.github.com/8009bed4e9bc4006fb59d3bec5c66e4e>

  7 packages built:

- calibre <https://gist.github.com/402972f6b90b0c6ab2c4dd83749b6741>
- gImageReader <https://gist.github.com/abbf17fcd7a08ace74c4277e0294bb15>
- horizon-eda <https://gist.github.com/448ed5087689dca412dad14e4cf01ca6>
- krename <https://gist.github.com/0303c4ba56b61cc0fcb9fd33032cabd8>
- offrss <https://gist.github.com/d7f9f7aa05e392d64b2416013154ed3e>
- podofo <https://gist.github.com/1bfb6d6e277aaa5bfbff320c443ba91e>
- scribus <https://gist.github.com/f9d355e84b44f4264952f64e5c2f078a>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>
Package does not have a maintainer. Consider adding yourself?
Near pkgs/development/libraries/podofo/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
Near pkgs/development/libraries/podofo/default.nix:35:5:
```
   |
35 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>
`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.
Near pkgs/development/libraries/podofo/default.nix:35:5:
```
   |
35 |     license = with licenses; [ gpl2 lgpl2 ];
   |     ^
```
