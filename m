From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writePython2: remove / writers.writePyPy{2,3}: init
Date: Sat, 01 Jan 2022 19:17:09 +0000
Message-ID: <150132.c1003604564@nixpkgs.nixlore.dev>
In-Reply-To: <150132@nixpkgs.nixlore.dev>
References: <150132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150132#issuecomment-1003604564
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> and no, “EOL” is not a good reason!
>
>It totally is for me: the CPython 2 interpreter and its standard library almost surely have security vulnerabilities that will never be fixed.

Good question what kind of data writePython scripts actually handle.

But even without looking into that, that's EOL for CPython2, not Python2. We have an upstream supported Python2 interpreter in Nixpkgs.
