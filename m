From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: 4.19 -> 4.20
Date: Fri, 26 May 2023 19:03:12 +0000
Message-ID: <234054.c1564809006@nixpkgs.nixlore.dev>
In-Reply-To: <234054@nixpkgs.nixlore.dev>
References: <234054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234054#issuecomment-1564809006
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we know why there is no release tarball?

otherwise `fetchFromGitiles` with `url = "https://review.coreboot.org/plugins/gitiles/coreboot";`  would be preferred over `fetchgit` (unless we need the git submodules?)
