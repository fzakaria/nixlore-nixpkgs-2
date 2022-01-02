From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rgbds: 0.5.1 -> 0.5.2
Date: Sun, 02 Jan 2022 21:28:56 +0000
Message-ID: <149232.c1003778197@nixpkgs.nixlore.dev>
In-Reply-To: <149232@nixpkgs.nixlore.dev>
References: <149232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149232#issuecomment-1003778197
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds for v0.5.1 are already failing on Hydra. I wanted to solve that along with the update.

But OK let's ask @NixOS/darwin-maintainers if someone can maybe build this locally and solve the linking issue?

```
ld: warning: ld: warning: ignoring file src/asm/charmap.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x4C 0x28 0x00 0x00 )ignoring file src/asm/fixpoint.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xA8 0x22 0x00 0x00 )
```
