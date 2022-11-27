From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Sun, 27 Nov 2022 13:14:59 +0000
Message-ID: <201485.r1194983138@nixpkgs.nixlore.dev>
In-Reply-To: <201485@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#pullrequestreview-1194983138
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just as a TODO: The commit history needs to be cleaned up (one commit per logical change - currently there are basically a few fixup commits - I'd suggest to either put everything into one commit or one to fix the build and one for the `-lgcc` changes (the latter would probably be better)).

Ideally this should also target `llvmPackages_git` as well (normally that would be required but `llvmPackages_git` is in bad shape since many PRs forget to target it and `llvmPackages_15` already has a PR that is stuck in limbo...).
