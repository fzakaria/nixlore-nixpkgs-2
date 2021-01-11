From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Mon, 11 Jan 2021 21:59:08 +0000
Message-ID: <97101.c758251375@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-758251375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Sorry for spamming you, but I'm really frustrated that I can't get it to build locally. It won't scale if I have to beg people to run the review script all the time.
> 
> I tried reinstalling Xcode Commandline Tools (prominent search suggestion for this issue), tried without them altogether, tried `stdenv = gccStdEnv;` - it's all the same, it fails to run the cross-compilation test binary during `configure` step. Any help here?

Disable the test? I have no better idea.
