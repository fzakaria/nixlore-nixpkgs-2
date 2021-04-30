From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Fri, 30 Apr 2021 15:46:34 +0000
Message-ID: <120549.c830186591@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-830186591
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't [see](http://cvsweb.netbsd.org/bsdweb.cgi/src/sys/arch/i386/stand/efiboot/Makefile?rev=1.5&content-type=text/x-cvsweb-markup&only_with_tag=netbsd-9-1-RELEASE) a way to disable it, but maybe we could patch it out?  I had a quick look for a way to not build a bootloader at all, but couldn't even see anything for that.
