From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.west: 0.8.0 -> 0.10.1
Date: Sat, 10 Apr 2021 11:25:43 +0000
Message-ID: <118951.r632912842@nixpkgs.nixlore.dev>
In-Reply-To: <118951@nixpkgs.nixlore.dev>
References: <118951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118951#pullrequestreview-632912842
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118951#issuecomment-817120004)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-118951/results/python38Packages.west/bin]$ west
/nix/store/h92zbdyw6kkhladwy9841i3l50xrbhp3-python3.9-pykwalify-1.7.0/lib/python3.9/site-packages/pykwalify/rule.py:343: SyntaxWarning: 'tuple' object is not callable; perhaps you missed a comma?
  ('nullable', 'nullable')
usage: west [-h] [-z ZEPHYR_BASE] [-v] [-V] <command> ...

The Zephyr RTOS meta-tool.

optional arguments:
  -h, --help            get help for west or a command
  -z ZEPHYR_BASE, --zephyr-base ZEPHYR_BASE
```
Change looks good to me.
