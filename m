From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uvesafb/v86d seems to conflict with a hardening option
Date: Thu, 08 Sep 2022 17:43:17 +0000
Message-ID: <190363.c1241034617@nixpkgs.nixlore.dev>
In-Reply-To: <190363@nixpkgs.nixlore.dev>
References: <190363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190363#issuecomment-1241034617
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error happens if overriding v86d with `hardeningDisable = [ "all" ]`

I've enabled SGX too in BIOS but it just shows different details about the error
```
set 08 14:39:41 nixos kernel: uvesafb: probe of uvesafb.0 failed with error -22
set 08 14:39:41 nixos kernel: uvesafb: vbe_init() failed with -22
set 08 14:39:41 nixos kernel: uvesafb: Getting VBE info block failed (eax=0x4f00, err=1)
set 08 14:39:41 nixos kernel: clocksource: Switched to clocksource tsc
set 08 14:39:41 nixos kernel: clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x271785701be, max_idle_ns: 440795203568 ns
set 08 14:39:41 nixos kernel: tsc: Refined TSC clocksource calibration: 2711.999 MHz
set 08 14:39:41 nixos kernel: Code: 89 fa 89 c7 83 fa 09 77 e9 b8 66 60 41 00 48 89 e1 48 89 c7 48 29 f1 b8 60 60 41 00 f3 a4 c3 48 01 fe 48 89 f8 48 39 f0 74 0a <80> >
```
