From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Mon, 07 Aug 2023 01:25:33 +0000
Message-ID: <247357.c1667051218@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1667051218
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that be better off as a source code comment in the top level packages declaration? Right there where the next person might be tempted to upgrade the default emacs version?

Yes and no. 
First, I tried to change the Emacs version and it failed. This failure was detected not by myself, but by other people. 
The typical course of action is, naturally, generate a reverse commit with useful info.

Also, I want to fill a bug report in the form of a GitHub issue.

> but I don't usually go about perusing every historical commit touching a file

And that's OK. However the commit messages are a source of information too, and they are accompanied by their respective diffs, providing useful context.

> If the information is important enough to let other people know (which I agree it is), well... isn't that's what comments are for after all? :D

OK, so I will update the code to include a comment as you suggested.
