From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: replace --no-clobber with --update=none
Date: Wed, 16 Aug 2023 14:25:01 +0000
Message-ID: <248735.c1680718547@nixpkgs.nixlore.dev>
In-Reply-To: <248735@nixpkgs.nixlore.dev>
References: <248735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1680718547
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the regression you refer to above @roberth?
```console
$ nix log /nix/store/0k4iji2nfkz3jhsilp0h7pf1rrwsiz5l-image-via-fake-chroot-customisation-layer.drv
*** buffer overflow detected ***: terminated
bash: line 9:    49 Aborted                 (core dumped) tar --sort name --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" --hard-dereference -cf $out/layer.tar .
```
