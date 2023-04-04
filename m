From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecrypt: init at 4.8
Date: Tue, 04 Apr 2023 09:45:02 +0000
Message-ID: <224383.r1370599564@nixpkgs.nixlore.dev>
In-Reply-To: <224383@nixpkgs.nixlore.dev>
References: <224383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224383#pullrequestreview-1370599564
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/224383#issuecomment-1495660546)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-224383]$ ./results/cdecrypt/bin/cdecrypt 
cdecrypt [DEV VERSION] - Wii U NUS content file decrypter
Copyright (c) 2020-2023 VitaSmith, Copyright (c) 2013-2015 crediar
Visit https://github.com/VitaSmith/cdecrypt for official source and downloads.

Usage: cdecrypt <file or directory>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
