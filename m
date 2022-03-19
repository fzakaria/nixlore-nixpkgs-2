From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zld 1.3.3
Date: Sat, 19 Mar 2022 12:34:01 +0000
Message-ID: <164663.c1073002162@nixpkgs.nixlore.dev>
In-Reply-To: <164663@nixpkgs.nixlore.dev>
References: <164663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164663#issuecomment-1073002162
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like there are two things.
there is llvm.lld and there is llvm.bintools.lld
the bintools one has an additional wrapper around it (can be found in bintools-wrapper/ld-wrapper.sh
here is the issue tracking it https://github.com/nixOS/nixpkgs/issues/24744

it's incredibly confusing, but yeah, llvm.bintools.lld seems to be the right one.
