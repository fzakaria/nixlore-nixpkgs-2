From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tcb: shadow hardening
Date: Fri, 15 Jan 2021 15:29:48 +0000
Message-ID: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The tcb package contains core components of our tcb suite implementing the alternative password shadowing scheme on Owl.

More information:
 - [shadow hardening](https://lwn.net/Articles/487620/)
 - [tcb](https://www.openwall.com/tcb/)
 - [man cb_convert](https://www.opennet.ru/man.shtml?topic=tcb_convert&category=8&russian=2)
 - [configuring gentoo to use openwall tcb](https://web.archive.org/web/20140923054517/http://felinemenace.org/~andrewg/configuring_gentoo_to_use_openwall_tcb/)

I could only do the tcb package - https://github.com/NixOS/nixpkgs/compare/master...Izorkin:shadow-tcb
Need add patch to shadow-utils - https://cvsweb.openwall.com/cgi/cvsweb.cgi/Owl/packages/shadow-utils/ and integrate to `/etc/pam.d/system-auth` and `/etc/nsswitch.conf`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109457
