From: "chrbauer" <chrbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for cross-ghc (target aarch64-android) for 8.10.7
Date: Sat, 25 Jun 2022 12:56:46 +0000
Message-ID: <179006.c1166278793@nixpkgs.nixlore.dev>
In-Reply-To: <179006@nixpkgs.nixlore.dev>
References: <179006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179006#issuecomment-1166278793
X-GitHub-Login: chrbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no bintoolsFor.strip.targetPrefix for target Aarch64 (see decl of bintoolsFor)
