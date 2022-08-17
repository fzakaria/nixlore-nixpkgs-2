From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Wed, 17 Aug 2022 17:18:45 +0000
Message-ID: <182840.c1218290348@nixpkgs.nixlore.dev>
In-Reply-To: <182840@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#issuecomment-1218290348
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I made LLVM git not out of date. What remains for this PR is packaging the runtime libraries, as the old way was deprecated previously and now removed.

I am also 1 patch away from finally upstreamming all of the GNU install dirs stuff, so that can finally go away! So *after* forking off 15 from LLVM git (which is just prior to underlying branch being forked with this PR), we should again bump LLVM git doing little but deleting patches!
