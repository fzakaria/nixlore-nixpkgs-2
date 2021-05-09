From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Sun, 09 May 2021 13:41:56 +0000
Message-ID: <120549.c835810378@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-835810378
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! The NetBSD change that breaks this for us, claims to be a fix for it! http://cvsweb.netbsd.org/bsdweb.cgi/src/sys/arch/i386/stand/efiboot/bootx64/ldscript.diff?r1=1.1&r2=1.2&only_with_tag=MAIN&f=h
