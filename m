From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Sat, 12 Sep 2020 07:57:40 +0000
Message-ID: <97658.c691439187@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691439187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At **this** moment, it feels like adding more "rebuild branches" can only come at the expense of some of those that we already have.  There are four with much work to do ATM: staging-{next,20.09,20.03} and glibc-232.

I hope that this will die down soon (except staging-next).  I think the glibc update might be already good enough to merge to staging, though we want more of the jobs to finish to know better ;-)

Generally it would be nice (wrt. efficiency) if we only had one or two feature branches (e.g. `glibc-232`) with many rebuilds active at one time, though I understand it may be hard for priorities of the contributors.
