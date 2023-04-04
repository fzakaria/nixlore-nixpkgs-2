From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux (powerpc)
Date: Tue, 04 Apr 2023 19:36:40 +0000
Message-ID: <224694.c1496495860@nixpkgs.nixlore.dev>
In-Reply-To: <224694@nixpkgs.nixlore.dev>
References: <224694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224694#issuecomment-1496495860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll handle this.

I don't have big-endian POWER hardware, but @alyssais pointed out that qemu can probably boot a BE kernel under emulation at full hardware speeds.  So if that works I can take care of the 32-bit POWER (which is mostly BE) too.
