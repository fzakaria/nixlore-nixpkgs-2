From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd: 3.0.3 -> 3.0.5
Date: Wed, 18 Aug 2021 09:16:02 +0000
Message-ID: <134543.c900955623@nixpkgs.nixlore.dev>
In-Reply-To: <134543@nixpkgs.nixlore.dev>
References: <134543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134543#issuecomment-900955623
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134543` at 3e4fd842 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vsftpd

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/ftp/vsftpd/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/ftp/vsftpd/default.nix:14:15:
```
   |
14 |   patches = [ ./CVE-2015-1419.patch ];
   |               ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-dirafter' doesn't match anything in file 'Makefile'
Near pkgs/servers/ftp/vsftpd/default.nix:38:0:
```
   |
38 |     description = "A very secure FTP daemon";
   | ^
```
--------

Result of `nixpkgs-review pr 134543` at 3e4fd842 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vsftpd
