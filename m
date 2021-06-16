From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump my packages
Date: Wed, 16 Jun 2021 09:21:46 +0000
Message-ID: <127061.c862199629@nixpkgs.nixlore.dev>
In-Reply-To: <127061@nixpkgs.nixlore.dev>
References: <127061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127061#issuecomment-862199629
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127061` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- audacious
- gjay
- libsidplayfp
- ptcollab
- punes
- qmplay2
- sidplayfp

Most binaries run. The binaries in qmplay2 crash with the following error, unrelated to bumps & reproducible on master:
```
Inconsistency detected by ld.so: dl-open.c: 913: _dl_open: Assertion `_dl_debug_initialize (0, args.nsid)->r_state == RT_CONSISTENT' failed!
```
