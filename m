From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Tue, 28 Mar 2023 00:07:03 +0000
Message-ID: <202856.c1486023108@nixpkgs.nixlore.dev>
In-Reply-To: <202856@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#issuecomment-1486023108
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will look into it. At first glance it is odd. I would rebase first:
> This branch is [1 commit ahead](https://github.com/yu-re-ka/nixpkgs/compare/NixOS:nixpkgs:master...musl-cross-go), [39032 commits behind](https://github.com/yu-re-ka/nixpkgs/compare/musl-cross-go...NixOS:nixpkgs:master) NixOS:master.

I think ofborg should handle better for this case 🤷 but it might be a merging issue because the codebase changed too much.
