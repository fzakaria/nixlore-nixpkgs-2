From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlftpfs: fix sandboxed builds on darwin
Date: Sat, 15 May 2021 18:31:40 +0000
Message-ID: <123133.c841705554@nixpkgs.nixlore.dev>
In-Reply-To: <123133@nixpkgs.nixlore.dev>
References: <123133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123133#issuecomment-841705554
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123133` at 99882992 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- curlftpfs

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/curlftpfs/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
