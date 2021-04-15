From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages*: fix paths to libcxx-0001-musl-hacks.patch
Date: Thu, 15 Apr 2021 11:01:02 +0000
Message-ID: <119527.c820334909@nixpkgs.nixlore.dev>
In-Reply-To: <119527@nixpkgs.nixlore.dev>
References: <119527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119527#issuecomment-820334909
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing! I mean this is more of a drive by fix since I ran into this when doing other stuff, so I'm mostly invested in `libc++` itself compiling and evaluating for musl `stdenv`s. FWIW if compilation of downstream users is broken for libc++ and musl then that is a different regression from what I'm attempting to fix here.
