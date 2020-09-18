From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: Accept hardcoded /tmp
Date: Fri, 18 Sep 2020 06:20:42 +0000
Message-ID: <97519.c694679399@nixpkgs.nixlore.dev>
In-Reply-To: <97519@nixpkgs.nixlore.dev>
References: <97519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97519#issuecomment-694679399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we'll need this.  Those strictness checks were reverted (ATM on `master` and `staging-20.09`), because such unintended cases were breaking more stuff in practice than anticipated.  A new version is planned in PR #97597 but it should be less strict and not give this problem.
