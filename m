From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] askalono: init at 0.4.6
Date: Sun, 22 Jan 2023 12:56:47 +0000
Message-ID: <212005.r1264764600@nixpkgs.nixlore.dev>
In-Reply-To: <212005@nixpkgs.nixlore.dev>
References: <212005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212005#pullrequestreview-1264764600
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/212005#issuecomment-1399477136)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-212005]$ ./results/askalono/bin/askalono crawl /home/fab/nixpkgs/
/home/fab/nixpkgs/COPYING
License: MIT (original text)
Score: 1.000
/home/fab/nixpkgs/nixos/COPYING
License: MIT (original text)
Score: 1.000
/home/fab/nixpkgs/pkgs/os-specific/linux/broadcom-sta/license.patch
Error: Confidence threshold not high enough for any known license
/home/fab/nixpkgs/pkgs/misc/documentation-highlighter/LICENSE
License: BSD-3-Clause (original text)
Score: 0.930
/home/fab/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/LICENSE.txt
License: GPL-3.0-only (original text)
Score: 0.998
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
