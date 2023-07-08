From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 04:11:24 +0000
Message-ID: <242108.c1626766768@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#issuecomment-1626766768
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a hunch what it might be. I’m testing a build with a clang 13 stdenv (and thus a clang 13 integrated assembler in cctools-llvm) to see if it also fails.
