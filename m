From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update.py version update
Date: Wed, 30 Mar 2022 11:13:18 +0000
Message-ID: <166347.c1082998711@nixpkgs.nixlore.dev>
In-Reply-To: <166347@nixpkgs.nixlore.dev>
References: <166347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166347#issuecomment-1082998711
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is causing this issue?
> 
> I am not sure, how do you build the package? Are you building the package on [553b2f0](https://github.com/NixOS/nixpkgs/commit/553b2f048a98c8432d04dfa38bb3e295d1b1c504) (and is the git tree clean)?

You are correct my bad seems like it's indeed still broken my bad I must have been building with unclean git tree I guess. After a hard reset, it fails for me as well.
