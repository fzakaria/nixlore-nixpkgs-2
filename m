From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 11:18:45 +0000
Message-ID: <143937.c955681067@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955681067
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git bisect good 398a73ac980f2e89981d8d704d7e800bb7a9bfaf
Bisecting: 10 revisions left to test after this (roughly 4 steps)
```
It's slow as usual.  The single step took 160 minutes, and I don't think it's a weak machine.
