From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dabet: init at 2.0.0
Date: Sat, 16 Apr 2022 07:42:14 +0000
Message-ID: <168528.r943835151@nixpkgs.nixlore.dev>
In-Reply-To: <168528@nixpkgs.nixlore.dev>
References: <168528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168528#pullrequestreview-943835151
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/168528#issuecomment-1100596524)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
..$ ./results/dabet/bin/dabet 
error: The following required arguments were not provided:
    --start-time <START_TIME>
    --end-time <END_TIME>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
