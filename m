From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] express #208478 as assertions
Date: Sat, 14 Jan 2023 04:44:17 +0000
Message-ID: <210019.c1382660311@nixpkgs.nixlore.dev>
In-Reply-To: <210019@nixpkgs.nixlore.dev>
References: <210019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210019#issuecomment-1382660311
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably depends on how one looks at the stage's description.

Oh I see.  If `pkgs.stdenv.name=="stdenv-stage4"`, then which of these is "the stage4 coreutils"?

```
pkgs.coreutils
pkgs.stdenv.__bootPackages.coreutils
```

The choice is arbitrary, and both choices have confusing corner cases.

I've updated the commit message.
