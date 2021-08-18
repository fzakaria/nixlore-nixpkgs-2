From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 1.5.1 -> 1.7.0
Date: Wed, 18 Aug 2021 06:05:45 +0000
Message-ID: <134567.c900836753@nixpkgs.nixlore.dev>
In-Reply-To: <134567@nixpkgs.nixlore.dev>
References: <134567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134567#issuecomment-900836753
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134567` at 6d5f7805 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sigil

  5 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/sigil/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `pcre16`.
Near pkgs/applications/editors/sigil/default.nix:2:35:
```
  |
2 | , boost, xercesc, hunspell, zlib, pcre16
  |                                   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/sigil/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `hunspell`.
Near pkgs/applications/editors/sigil/default.nix:2:19:
```
  |
2 | , boost, xercesc, hunspell, zlib, pcre16
  |                   ^
```
- warning: unused-argument

Unused argument: `zlib`.
Near pkgs/applications/editors/sigil/default.nix:2:29:
```
  |
2 | , boost, xercesc, hunspell, zlib, pcre16
  |                             ^
```
--------

Result of `nixpkgs-review pr 134567` at 6d5f7805 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sigil
