From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 25 Nov 2022 23:07:53 +0000
Message-ID: <201859.c1327924674@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1327924674
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [figsoda](https://github.com/figsoda): Is it possible to package resholve with opy instead of python2?

Link? Not familiar with opy and don't see an obvious match in google or grepping nixpkgs.

> [7c6f434c](https://github.com/7c6f434c): Hm, Oil FAQ seems to imply that PyPy has worse performance on that specific code but no other problems? Would at least resholve work with PyPy27 Oil?

I don't think I've checked this before, but I'm willing to try it out if we're going to be retaining it (and there aren't other build-time blockers to trashing py27).
