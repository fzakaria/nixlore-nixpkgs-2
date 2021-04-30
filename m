From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw88: 2021-04-19 -> 2021-04-27
Date: Fri, 30 Apr 2021 15:54:45 +0000
Message-ID: <121274.c830191741@nixpkgs.nixlore.dev>
In-Reply-To: <121274@nixpkgs.nixlore.dev>
References: <121274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121274#issuecomment-830191741
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure this update causes the issue, my system froze and locked up 3 times in the last hour and I haven't had any lockups happen before.

There's also this kernel log message right before the lockups:
`kernel: refused connection: IN=wlo1 OUT= MAC=<REDACTED> SRC=192.168.178.1 DST=192.168.178.20 LEN=60 TOS=0x00 PREC=0x00 TTL=64 ID=22107 DF PROTO=TCP SPT=52440 DPT=80 WINDOW=14600 RES=0x00 SYN URGP=0`
