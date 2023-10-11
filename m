From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] quartus-prime-lite: improvements & fixes
Date: Wed, 11 Oct 2023 17:29:14 +0000
Message-ID: <257089.c1758160407@nixpkgs.nixlore.dev>
In-Reply-To: <257089@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089#issuecomment-1758160407
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not familiar with that tool, but the GUI comes up (with seemingly working fonts) both on nixpkgs-unstable and on this PR branch. I suggest making further imrovements in other PRs.
> 
> All this should need is to add the two packages under `# qsys requirements` in `targetPkgs`.

I see, but since I don't know how to test it, and qsys-edit already launch for me, I'd prefer if that can be done in another PR. (You also mentioned other fixes (qemu), which I don't feel comfortable with including here just because it's related to quartus.)
