From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.musl64.go: fix build
Date: Sat, 17 Dec 2022 13:02:07 +0000
Message-ID: <202856.c1356248673@nixpkgs.nixlore.dev>
In-Reply-To: <202856@nixpkgs.nixlore.dev>
References: <202856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202856#issuecomment-1356248673
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka Anything else stopping this PR?

If it is just rebuilding for darwin and is not breaking anything, I guess targeting staging would be fine.
Darwin should not be stopping us from having a working go musl compiler... =\

Can you replicate changes to 1.18 as zowoq requested?
