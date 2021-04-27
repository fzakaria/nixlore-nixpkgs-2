From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_12: Finalize reorganizing the files
Date: Tue, 27 Apr 2021 09:38:08 +0000
Message-ID: <120506.c827467641@nixpkgs.nixlore.dev>
In-Reply-To: <120506@nixpkgs.nixlore.dev>
References: <120506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120506#issuecomment-827467641
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying it to all LLVM versions might help for some changes (and should at least be easy to do, if necessary) but our LLVM expressions are already pretty unmaintained (I don't think there's even one active maintainer) and seem to need some serious cleanup.
Anyway, agreed that it would be helpful but IMO LLVM is already more (or less) bit rotting and I'm currently attempting to make more aggressive changes to recent versions in the hopes of preventing it from becoming a lost cause. However, what we'd really need is a proper team of active maintainers for LLVM.
