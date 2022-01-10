From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spidermonkey: Add riscv64 support
Date: Mon, 10 Jan 2022 19:13:06 +0000
Message-ID: <125301.c1009258567@nixpkgs.nixlore.dev>
In-Reply-To: <125301@nixpkgs.nixlore.dev>
References: <125301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125301#issuecomment-1009258567
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no meaningful way to test this, but it builds fine for RISC-V (cross) and review suggests it should be a no-op for other arches.

You can run the `js` executable under binfmt and it should give you a JS REPL.

> Can we rebase and merge this?

Sure, rebased on staging and fixed the conflict.
