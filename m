From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 24 Dec 2020 06:36:02 +0000
Message-ID: <105026.c750770516@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-750770516
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One interesting thing I noticed while playing with Nix on M1 is that `aarch64` binaries are larger:

I would say that this is to be expected.  AArch64 has fixed-length 32-bit instructions.  X86_64 has variable length, therefore expect the code density to be higher in x86_64 code.
