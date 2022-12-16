From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Fri, 16 Dec 2022 18:07:00 +0000
Message-ID: <202856.c1355337256@nixpkgs.nixlore.dev>
In-Reply-To: <202856@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#issuecomment-1355337256
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this patch at `linux-x86_64`, `pkgsCross.musl64.go` builds for me.

But `pkgsMusl.go` does not build (logs: https://termbin.com/p1x9). (Which is a different issue (as you pointed out bellow)! Nevermind.)

This fix is an advancement and desirable, thanks!
