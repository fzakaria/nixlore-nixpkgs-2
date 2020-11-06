From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/*: add final newline to multiple files
Date: Fri, 06 Nov 2020 02:43:17 +0000
Message-ID: <102950.c722774874@nixpkgs.nixlore.dev>
In-Reply-To: <102950@nixpkgs.nixlore.dev>
References: <102950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102950#issuecomment-722774874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinisil
> A few reasons:
> 
> * We have a rule about this in our .editorconfig file and github's checks fail if someone changes one of these files without adding a final newline.
> * Some editors like vim or nano also add it every time a file that didn't previously have a final newline is saved, causing unnecessary noise in git diffs.
> * It's part of both the POSIX and C standard, Linters and Compilers complain about this and some commands like `cat` or `wc -l` don't work as expected.

git can't generate good diffs of last lines without a new line behind it.
