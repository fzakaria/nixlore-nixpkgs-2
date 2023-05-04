From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 19:33:32 +0000
Message-ID: <229852.c1535305410@nixpkgs.nixlore.dev>
In-Reply-To: <229852@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#issuecomment-1535305410
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the only potential downside to this change is: the packages that aren't super sensitive to their LLVM version that have been able to benefit _passively_ from us bumping `llvmPackages_latest` will no longer be able to do so if they're ever made to use something other than `llvmPackages`. For example: if an infrequently maintained package is made to use a newer-than-`llvmPackages` version but then isn't bumped for many years.

This is true in theory, but not in practice, because in practice we have not been bumping llvmPackages_latest at all.  It came close to not even getting bumped to 14.
