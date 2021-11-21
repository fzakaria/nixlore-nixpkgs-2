From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: backport patch to accomodate system library changes in Big Sur
Date: Sun, 21 Nov 2021 03:54:57 +0000
Message-ID: <146477.c974751037@nixpkgs.nixlore.dev>
In-Reply-To: <146477@nixpkgs.nixlore.dev>
References: <146477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146477#issuecomment-974751037
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing it should work to just copy the output path (/nix/store/...python3.9/) using something like rsync. I'm going to test this soon and post the results here.

I think nix-copy-closure is the most convenient way, since it ensures the entire dependency graph is copied
