From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us killed by SIGILL
Date: Tue, 24 May 2022 14:38:14 +0000
Message-ID: <174147.c1136015732@nixpkgs.nixlore.dev>
In-Reply-To: <174147@nixpkgs.nixlore.dev>
References: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147#issuecomment-1136015732
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like version 5.10.6 (3192) is out for linux now, so it might be worth trying that too.

Cheers, that seems to resolve the problem.

> You don't happen to be using an ancient or unusual processor do you?

Not really, it’s an i9-10885H.

In case you’re still curious for whatever reason, I’ve attached the information copied from gdb. Otherwise I’d say this issue is obsoleted by the new Zoom release. (NB `disassemble` just said “No function contains program counter for selected frame.”)

[backtrace.txt](https://github.com/NixOS/nixpkgs/files/8763688/backtrace.txt)
[procmap.txt](https://github.com/NixOS/nixpkgs/files/8763691/procmap.txt)
