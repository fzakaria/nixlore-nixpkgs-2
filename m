From: "luhuaei" <luhuaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: add patches for nix
Date: Tue, 10 Aug 2021 15:16:04 +0000
Message-ID: <133211.c896117126@nixpkgs.nixlore.dev>
In-Reply-To: <133211@nixpkgs.nixlore.dev>
References: <133211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133211#issuecomment-896117126
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I am sorry. The patch cause build error. First time, I submit with a `nix-support.patch` file, but the ` r-rmcgibbo` suggest the add some comment about this patch file. Finally I use the `fetchpatch` function to get patch, but I ignore the source file from pypi(pymupdf 1.18.16) and the `fetchpatch` fetch the latest commit patch.

cause the below error, because setup.py already updated
```
patching file setup.py
Hunk #1 FAILED at 36 (different line endings).
Hunk #2 FAILED at 45 (different line endings).
2 out of 2 hunks FAILED -- saving rejects to file setup.py.rej
```
