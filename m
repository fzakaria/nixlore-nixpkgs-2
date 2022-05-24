From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us killed by SIGILL
Date: Tue, 24 May 2022 14:59:04 +0000
Message-ID: <174147.c1136041482@nixpkgs.nixlore.dev>
In-Reply-To: <174147@nixpkgs.nixlore.dev>
References: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147#issuecomment-1136041482
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case you’re still curious for whatever reason, I’ve attached the information copied from gdb. Otherwise I’d say this issue is obsoleted by the new Zoom release. (NB `disassemble` just said “No function contains program counter for selected frame.”)
> 
> [backtrace.txt](https://github.com/NixOS/nixpkgs/files/8763688/backtrace.txt) [procmap.txt](https://github.com/NixOS/nixpkgs/files/8763691/procmap.txt)

Thanks, that's pretty interesting; something jumps into the middle of an instruction. Good that updating it works anyway.
