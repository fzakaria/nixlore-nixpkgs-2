From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Sat, 20 May 2023 21:08:04 +0000
Message-ID: <229786.c1556005811@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#issuecomment-1556005811
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the current branch. I expect I’ll be opening separate PRs to fix things that don’t build with the new clang that aren’t really needed for the bootstrap (or fail immediately). I still need to do some cleanup on commit messages before marking this ready and review any other issues that could be resolved/affected. I dropped the `platforms.nix` changes for now.
