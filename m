From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glib: fix build for FreeBSD
Date: Thu, 26 Jan 2023 18:25:34 +0000
Message-ID: <212785.c1405421222@nixpkgs.nixlore.dev>
In-Reply-To: <212785@nixpkgs.nixlore.dev>
References: <212785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212785#issuecomment-1405421222
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the confusion.  I thought we were talking about this comment, referring to libelf, which is in base (although there is also a port):

>  We might end up wanting to use freebsd.libelf — I'm not sure, but currently it doesn't even build so it's out of consideration for now.

But the message you quote refers to glib, which is in ports.
