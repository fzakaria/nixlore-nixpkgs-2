From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl5.36.0-XML-LibXML test failures on `staging`
Date: Thu, 13 Jul 2023 11:07:30 +0000
Message-ID: <243214.c1634050595@nixpkgs.nixlore.dev>
In-Reply-To: <243214@nixpkgs.nixlore.dev>
References: <243214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243214#issuecomment-1634050595
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quick search online for dups:
- https://bugs.gentoo.org/show_bug.cgi?id=906095 (recent, probably same bug)
- https://rt.cpan.org/Public/Bug/Display.html?id=88375 (old, but seems to hint libxml2 upgrade is a likely candidate for this test to fail)
 
try reverting 7d9be8a366921ed8193a4b58a8e8bde5f94daa1d (libxml2: 2.10.4 → 2.11.4) ?
