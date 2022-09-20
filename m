From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libtapi: update for cross-compilation
Date: Tue, 20 Sep 2022 17:57:44 +0000
Message-ID: <190254.c1252712213@nixpkgs.nixlore.dev>
In-Reply-To: <190254@nixpkgs.nixlore.dev>
References: <190254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190254#issuecomment-1252712213
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an easy test case for verifying this from x86_64-darwin?

I think the most immediate dependency is `cctools`, so you can try building `pkgsCross.aarch64-darwin.darwin.cctools` to verify. It will fail pretty early in the build of `libtapi` without the patch in this PR.
