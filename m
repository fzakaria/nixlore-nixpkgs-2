From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc fails to build on macOS
Date: Fri, 29 Jan 2021 18:11:12 +0000
Message-ID: <103356.c769963949@nixpkgs.nixlore.dev>
In-Reply-To: <103356@nixpkgs.nixlore.dev>
References: <103356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103356#issuecomment-769963949
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was fixed in #107744. Native compilation is not supported:
```
configure: error: 
*** The GNU C library is currently unavailable for this platform.
*** If you are interested in seeing glibc on this platform visit
*** the "How to submit a new port" in the wiki:
***   https://sourceware.org/glibc/wiki/#Development
*** and join the community!
```
