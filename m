From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsync: 2.3.1 -> 2.3.2
Date: Sun, 11 Apr 2021 13:20:17 +0000
Message-ID: <119125.c817307050@nixpkgs.nixlore.dev>
In-Reply-To: <119125@nixpkgs.nixlore.dev>
References: <119125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119125#issuecomment-817307050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119125` at 89fb8850 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- burp
- dar
- deja-dup
- duplicity
- duply
- librsync
- rdiff-backup

--------

Result of `nixpkgs-review pr 119125` at 89fb8850 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- burp
- dar
- deja-dup
- duplicity
- duply
- librsync
- rdiff-backup

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/librsync/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
