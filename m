From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Fri, 29 Apr 2022 15:20:32 +0000
Message-ID: <170856.c1113441230@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113441230
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's dmesg output: https://gist.github.com/vlinkz/c15793a41d18843ab6a826d6a7458c53.
Important part:
```
[ 2585.280589] nouveau 0000:01:00.0: Enabling HDA controller
[ 2585.609158] nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444 [ PRIVRING ]
[ 2586.569490] nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444 [ PRIVRING ]
[ 2587.652614] nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444 [ PRIVRING ]
```
