From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Wed, 02 Jun 2021 08:56:28 +0000
Message-ID: <125234.c852848181@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-852848181
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the perspective of the GNU toolchain, it's supposed to be i486--netbsdelf. It's "netbsdelf" because the (very old) NetBSD i386 target is for a.out binaries.

GNU understands i686-unknown-netbsdelf fine as well, so I think I'd like to go with that for consistency.

> However, I don't think nixpkgs groks i486 as a target. It is probably worth supporting as a target, because besides retro machines, AMD Geode LX embedded boards (commonly used for e.g. outdoor wifi access points) are 586-class.

Working on it. :)
