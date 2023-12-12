From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_*.clang-unwrapped: make scan-build work
Date: Tue, 12 Dec 2023 13:40:40 +0000
Message-ID: <144302.c1852055226@nixpkgs.nixlore.dev>
In-Reply-To: <144302@nixpkgs.nixlore.dev>
References: <144302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144302#issuecomment-1852055226
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I get some feedback on this (again)? For me there are the following questions:

* Should we move `scan-build` to `dev` instead of `bin`?
* What about the closure size with `perl` included? Would it be better to require the user of `scan-build` to “bring their own perl” and leave the `/usr/bin/env perl` shebang unpatched?
