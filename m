From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 17:32:13 +0000
Message-ID: <218870.c1483878017@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483878017
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `lib.warn` for things reachable by attribute name is, even when not breaking the checks outright, discouraged. The renaming + source code comments about dropping soon should be enough.

A release note entry is welcome but not absolutely indispensable, I think.

If Nyxt and StumpWM work with new stuff, let's roll forward. CLPM, maybe leave back in a working state, and hopefully when it's next updated, it's migrated. Or maybe it gets into Quicklisp…
