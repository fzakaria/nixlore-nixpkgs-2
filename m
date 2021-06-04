From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 16:21:44 +0000
Message-ID: <125234.c854854405@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854854405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every single thing that uses a GNU build system would break.

Would it?  As far as I can tell, the GNU build system understands "netbsdelf" and "netbsd" identically on all platforms that use elf by default?  configure scripts I've looked at seem to all check for `*-*-netbsd*`.
