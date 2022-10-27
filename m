From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Thu, 27 Oct 2022 00:33:14 +0000
Message-ID: <197185.c1292810986@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#issuecomment-1292810986
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Commit messages are fixed; I've gotten too used to the squash merge with copied PR description workflow.

Thanks also for the nudge towards correctness. Rather than naively picking the last digest, this now uses the [official Standard Subresource Integrity package](https://www.npmjs.com/package/ssri) to parse the integrity and choose the best algorithm. I re-ran my test case (and dogfooded the local yarn2nix generation) and it still works.

I also ran the formatting script for my changes, but it caught a bunch of other formatting issues. I figured it would be best to include that.
