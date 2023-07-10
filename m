From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Mon, 10 Jul 2023 04:02:27 +0000
Message-ID: <240235.c1628094712@nixpkgs.nixlore.dev>
In-Reply-To: <240235@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#issuecomment-1628094712
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbidne Ah yeah, sorry I missed that!

I actually tried applying your PR as a patch, and it didn't seem to actually fix the test error for me.  I'm not sure why, but maybe it is just the difference between the sdist build and the environment nix runs in.

However, I did take your change from this PR and apply it in 3ba086a64b3.  So `rest-rewrite` is now working.

If this is a package you frequently use, you may want to think about adding yourself as the maintainer, so you can see if it ends up breaking in the future.

Thanks!
