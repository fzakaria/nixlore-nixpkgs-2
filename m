From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sat, 25 Feb 2023 12:24:36 +0000
Message-ID: <212828.c1445092404@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1445092404
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry.. i forgot to ask you to run `bt` in gdb if you get a segfault. That was actually supposed to give you the stack trace. Updated the instruction above.

But from the looks of it, there's something wrong with d-bus in your system and this is a plasma bug, not a latte-dock or nix bug. The best course of action for you would be to create an issue in KDE bug tracker and attack system info, stack trace, and other relevant data.
