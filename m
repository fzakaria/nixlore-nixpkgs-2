From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 17 Sep 2021 16:58:26 +0000
Message-ID: <133808.c921944866@nixpkgs.nixlore.dev>
In-Reply-To: <133808@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#issuecomment-921944866
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I believe I have found a proper fix to this issue on the stdenv side. (code that produces same result but doesn't interfere with the underlying Nix issue)

Pending some testing, I'll make a PR that re-adds the function with my fixes.

Since you merged #138186 into `staging-next`, should I base my PR off that branch? I'm not sure if it'll cause merge conflicts if I do it off `master` or `staging`, so just want to make sure.
