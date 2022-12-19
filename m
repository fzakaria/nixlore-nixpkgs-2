From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: fix validator service not setting arguments properly
Date: Mon, 19 Dec 2022 10:26:21 +0000
Message-ID: <206325.c1357427052@nixpkgs.nixlore.dev>
In-Reply-To: <206325@nixpkgs.nixlore.dev>
References: <206325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206325#issuecomment-1357427052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... I see that this issue is still present on nixpkgs master, and this causes no large rebuild at all.  Therefore the right process would be:
- open this as a pull request against master
- ideally get relevant people to review, though in this case it seems a no-brainer
- apply `backport release-22.11` label to the PR (at any time), so that a backport PR is automatically created after merging the master PR
