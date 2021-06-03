From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Thu, 03 Jun 2021 10:50:41 +0000
Message-ID: <125210.r675142805@nixpkgs.nixlore.dev>
In-Reply-To: <125210@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#pullrequestreview-675142805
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
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125210#issuecomment-853776991)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125210]$ ./results/pferd/bin/pferd -h
usage: pferd [-h] [--version] [--config PATH] [--dump-config] [--dump-config-to PATH] [--debug-transforms] [--crawler NAME] [--working-dir PATH] [--explain] [--status] [--report] [--share-cookies] {local,kit-ilias-web} ...

optional arguments:
  -h, --help            show this help message and exit
  --version             show program's version number and exit
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
