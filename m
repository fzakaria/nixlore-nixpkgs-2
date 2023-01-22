From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosfstools: fix build for FreeBSD
Date: Sun, 22 Jan 2023 23:20:34 +0000
Message-ID: <212182.c1399638395@nixpkgs.nixlore.dev>
In-Reply-To: <212182@nixpkgs.nixlore.dev>
References: <212182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212182#issuecomment-1399638395
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't verify whether it now builds on FreeBSD.

That's okay, OfBorg can!

@OfBorg build pkgsCross.x86_64-freebsd.dosfstools

(That cross-compiles it for FreeBSD from Linux.)
