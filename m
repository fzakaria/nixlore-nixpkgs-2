From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 16:46:56 +0000
Message-ID: <213256.c1407713215@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1407713215
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I definitely don't think it's easier to produce man pages with DocBook.  For one thing, you have to figure out how to build the DocBook man pages, but with mdoc, there's no build step necessary — you just ran `man` on the file you're working with.  In either case, you likely don't need to go out of your way to learn the syntax and can copy what you need from elsewhere in the man pages.

The middle of the "good at generating man pages" and "easy for humans to write" Venn diagram is AsciiDoc, but it would be a bit strange to have _just_ the man pages in AsciiDoc when it's so similar to markdown.  It really drives home that AsciiDoc would have been a much better choice than Markdown overall, but oh well…
