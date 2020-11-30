From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 5.2.0 -> 6.1.0
Date: Mon, 30 Nov 2020 17:53:50 +0000
Message-ID: <105444.c735942633@nixpkgs.nixlore.dev>
In-Reply-To: <105444@nixpkgs.nixlore.dev>
References: <105444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105444#issuecomment-735942633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build segfaults on darwin:

```
make[2]: *** [Makefile:30829: libgui/languages/be_BY.qm] Error 139
  /nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash: line 1: 39250 Segmentation fault: 11  lrelease -silent -qm libgui/languages/de_DE.qm libgui/languages/de_DE.ts
  make[2]: *** [Makefile:30829: libgui/languages/de_DE.qm] Error 139
  make[2]: Leaving directory '/private/tmp/nix-build-octave-6.1.0.drv-0/octave-6.1.0'
  make[1]: *** [Makefile:27510: all-recursive] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-octave-6.1.0.drv-0/octave-6.1.0'
```
