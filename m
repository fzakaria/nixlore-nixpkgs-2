From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: fix privacy breach
Date: Mon, 19 Apr 2021 16:11:28 +0000
Message-ID: <119861.c822592407@nixpkgs.nixlore.dev>
In-Reply-To: <119861@nixpkgs.nixlore.dev>
References: <119861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119861#issuecomment-822592407
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you have an upstream commit for this change?
> 
> [golang/tools@9712d02](https://github.com/golang/tools/commit/9712d02be394497cca363d5276a3cb7236d39984)

That... does the opposite of this though? It's not really clear to me if we want to diverge from upstream in this way for non-packaging reasons - this can be done by end-users in their system configs, for example.
