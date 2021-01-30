From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 1.1.0 -> 1.2.0
Date: Sat, 30 Jan 2021 17:27:57 +0000
Message-ID: <111225.r579785362@nixpkgs.nixlore.dev>
In-Reply-To: <111225@nixpkgs.nixlore.dev>
References: <111225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111225#pullrequestreview-579785362
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111225#issuecomment-770246358)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111225]$ sudo ./results/gparted/bin/gpartedbin -v
GParted 1.2.0
configuration --enable-online-resize
libparted 3.3
Could not stat device -v - No such file or directory.
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
