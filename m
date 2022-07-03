From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools fails to cross-compile for powerpc64
Date: Sun, 03 Jul 2022 21:27:41 +0000
Message-ID: <179714.c1173174875@nixpkgs.nixlore.dev>
In-Reply-To: <179714@nixpkgs.nixlore.dev>
References: <179714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179714#issuecomment-1173174875
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some more rationale for using elfv2 in my original ppc64be PR https://github.com/NixOS/nixpkgs/pull/111345. It's true that some older packages have problems with elfv2, but modern packages can have problems with elfv1 or outright refuse to support it, so I thought elfv2 would be a more reliable default going forward. FreeBSD, Gentoo, and Void Linux repos are useful for finding elfv2 patches, e.g. https://github.com/void-linux/void-packages/blob/6c1192cbf166698932030c2e3de71db1885a572d/srcpkgs/nettle/patches/ppc64-elfv2.patch
