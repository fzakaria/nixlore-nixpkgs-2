From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-03 -> 2022-04
Date: Sat, 09 Apr 2022 14:09:24 +0000
Message-ID: <167968.c1094040072@nixpkgs.nixlore.dev>
In-Reply-To: <167968@nixpkgs.nixlore.dev>
References: <167968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167968#issuecomment-1094040072
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Madouura what about the failed arm test?
> 
> https://github.com/NixOS/nixpkgs/pull/167968/checks?check_run_id=5953412333

I'm not really sure, it seems to be happening in ``nixosTests.bcachefs``.
If it happens again, perhaps we should remove ARM from the supported platforms for this package for a while until we can confirm it's fixed?
