From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix musl build
Date: Mon, 16 Aug 2021 13:27:53 +0000
Message-ID: <134293.c899510829@nixpkgs.nixlore.dev>
In-Reply-To: <134293@nixpkgs.nixlore.dev>
References: <134293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134293#issuecomment-899510829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, hydra seems to be failing the build on coreutils here
> https://github.com/NixOS/nixpkgs/pull/134293/checks?check_run_id=3339225571
> Perhaps it's unrelated ?

yes, have seen that a few times before as well. May very well be that pkgsMusl.coreutils is broken atm.
