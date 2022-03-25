From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages_14.openmp: unbreak
Date: Fri, 25 Mar 2022 17:32:09 +0000
Message-ID: <163868.c1079249465@nixpkgs.nixlore.dev>
In-Reply-To: <163868@nixpkgs.nixlore.dev>
References: <163868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163868#issuecomment-1079249465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill is the issue that the GNU install dirs LLVM patches only contain too much stuff, or do they sometimes not contain enough stuff? If just tthe former I might have reflog, but honestly I would just start with what's in Nixpkgs as more of a known-good state.
