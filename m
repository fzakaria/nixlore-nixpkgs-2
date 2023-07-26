From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 07:46:29 +0000
Message-ID: <228139.c1651159245@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1651159245
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval for `claws-mail` (which I haven't actually used in over a year) but everything else was fine.  Builds underway; I'll check back in the morning.

Built on:
- [x] `aarch64-linux` laptop packageset (cross from `x86_64-linux`)
- [x] `mips64el-linux` router packageset (cross from `x86_64-linux`)
  - [x] `abi=64` (stuff that uses `rust`, `golang`, and `boost-context`)
  - [x] `abi=n32` (everything else)

Edit: got up to `firefox`, `chromium` and `qutebrowser` (all three still building but I expect they will succeed) with only four failures.  I'll diagnose those in the morning.
