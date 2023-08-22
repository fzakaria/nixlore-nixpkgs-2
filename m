From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.61 -> 2.1.65
Date: Tue, 22 Aug 2023 15:38:43 +0000
Message-ID: <229480.c1688454734@nixpkgs.nixlore.dev>
In-Reply-To: <229480@nixpkgs.nixlore.dev>
References: <229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229480#issuecomment-1688454734
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up, @tjni, appreciated.

I'm not sure if we'll need to cherry pick that or not.
Since it's related to wheel packaging, I think it's likely that if the package still builds, there's a decent chance it's fine.

It looks like there's not yet a hydra build for those changes on staging, so checking properly would also require recompiling pretty much the entire world, not just anki.
I think I'll wait on hydra to get something built, see if hydra hits an evaluation error for the current 2.1.61 anki package, and then also see if I can check this update with the staging changes.
