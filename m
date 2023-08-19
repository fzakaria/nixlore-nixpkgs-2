From: "adomixaszvers" <adomixaszvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: use patched xrdp sources when building xorgxrdp
Date: Sat, 19 Aug 2023 13:49:03 +0000
Message-ID: <250189.c1684947592@nixpkgs.nixlore.dev>
In-Reply-To: <250189@nixpkgs.nixlore.dev>
References: <250189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250189#issuecomment-1684947592
X-GitHub-Login: adomixaszvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chvp, it is working fine :).
```console
❯ setxkbmap -print -verbose 10
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/base...
Trying to load rules file /nix/store/3l18zaf6mi7fby8a6amsh2nlldrcbax4-setxkbmap-1.3.2/share/X11/xkb/rules/base...
Success.
Applied rules from base:
rules:      base
model:      pc104
layout:     lt
Trying to build keymap using the following components:
keycodes:   xfree86+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+lt
geometry:   pc(pc104)
xkb_keymap {
	xkb_keycodes  { include "xfree86+aliases(qwerty)"	};
	xkb_types     { include "complete"	};
	xkb_compat    { include "complete"	};
	xkb_symbols   { include "pc+lt"	};
	xkb_geometry  { include "pc(pc104)"	};
};
```
`lt` stands for Lithuanian layout which I use.
