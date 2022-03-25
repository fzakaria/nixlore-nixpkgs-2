From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unicorn: fix build on aarch64-darwin
Date: Fri, 25 Mar 2022 18:24:37 +0000
Message-ID: <165680.c1079289222@nixpkgs.nixlore.dev>
In-Reply-To: <165680@nixpkgs.nixlore.dev>
References: <165680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165680#issuecomment-1079289222
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PRs, i've cleaned up the commits and switched to `(stdenv.isDarwin && stdenv.isAarch64)`.


in the future please fixup the commits with `git rebase` fixing up https://git-rebase.io/#fixup
