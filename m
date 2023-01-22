From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cython: 0.29.32 -> 0.29.33
Date: Sun, 22 Jan 2023 19:24:53 +0000
Message-ID: <211703.c1399581598@nixpkgs.nixlore.dev>
In-Reply-To: <211703@nixpkgs.nixlore.dev>
References: <211703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211703#issuecomment-1399581598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^^
  18178 x86_64-darwin
  32818 x86_64-linux
```
This is very large, and `staging-next` has roughly 50% binaries already.  So I won't cherry-pick that, unless this is considered urgent (doesn't seem so to me at a quick glance).
