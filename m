From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Improve section on how to use Quicklisp/ASDF/other library manager for `lisp-modules`
Date: Tue, 22 Aug 2023 14:46:15 +0000
Message-ID: <248132.c1688333043@nixpkgs.nixlore.dev>
In-Reply-To: <248132@nixpkgs.nixlore.dev>
References: <248132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248132#issuecomment-1688333043
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regards to the first few improvement I can think of is:

https://github.com/NixOS/nixpkgs/blob/044b56eb42730951627bbb7369bc7b2278207dec/doc/languages-frameworks/lisp.section.md?plain=1#L40-L48

In the above snippet, the symlink `result` is missing.

and

https://github.com/NixOS/nixpkgs/blob/044b56eb42730951627bbb7369bc7b2278207dec/doc/languages-frameworks/lisp.section.md?plain=1#L74-L80

Both of them don't work, if I just type it on my console. I was however, able to figure out how to make the last one work - `cd` to `nixpkgs/pkgs/development/lisp-modules` and then run the command. There might be other such incomplete parts in the documentation that I've forgotten, because I've not touched in two weeks.
