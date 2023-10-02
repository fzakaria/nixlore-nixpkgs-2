From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Mon, 02 Oct 2023 18:07:07 +0000
Message-ID: <258407.c1743500728@nixpkgs.nixlore.dev>
In-Reply-To: <258407@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#issuecomment-1743500728
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it takes a while to build because depending on the branch, you have different luck to hit the cache. 
- staging has almost nothing in cache
- master has few things in cache
- nixpkgs-unstable has almost everything in cache (but proprieatry software) 
- same for nixos-unstable but it runs more tests to make sure you dont screw your bootloader for instance. That's what you should be using (or a stable branch) for your system

https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
