From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 20 Oct 2023 18:46:10 +0000
Message-ID: <258614.c1773226509@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1773226509
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy Can you please split the initial `llvmPackages_16` copy out from [`llvmPackages_17: init`](https://github.com/NixOS/nixpkgs/pull/258614/commits/68467dfe89c85c6598d4b9a02dc3ace8c56b4c93) into its own commit? (for example: see the first commit on the initial LLVM [14](https://github.com/NixOS/nixpkgs/pull/162104/commits) and [15](https://github.com/NixOS/nixpkgs/pull/194634/commits) PRs)

This would make reviewing this PR easier and makes it a little easier to figure out where changes actually originated when tracing through the commit history.

Ideally we'd also have the modifications to `llvmPackages_17` split into multiple commits that modify  `llvmPackages_git` as needed but at this point (given how far `_git` has fallen behind) I think we're willing to compromise on this.
