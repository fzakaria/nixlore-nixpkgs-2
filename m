From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: use mesonEmulatorHook for cross compilation
Date: Sat, 05 Aug 2023 08:01:28 +0000
Message-ID: <245124.c1666432650@nixpkgs.nixlore.dev>
In-Reply-To: <245124@nixpkgs.nixlore.dev>
References: <245124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245124#issuecomment-1666432650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meh, too bad we have to use an emulator, it prevents any non-emulator supported platform from working.

Yeah I agree; hopefully upstream fixes this.

There are extended instruction sets for some architectures that QEMU doesn't support, and `p11-kit` is nowhere near as important as access to those accelerators.
