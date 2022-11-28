From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 09:47:30 +0000
Message-ID: <201859.c1328798127@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328798127
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think we should deprecate it instead of trying to provide any level of life support. We won't be able to keep up properly anyway.
> 
> Just to add some discussion about this point: would this really be that difficult? It seems Python 2.7 had 2 high/critical CVEs per year, so this doesn't look that bad.
> 
> I think I will try to switch our derivation from upstream to ActiveState's Python 2.7 later on. It would basically give us support "for free" if we could just point to the GitHub sources (@r-ryantm bot them would do the updates).
> 
> ActiveState's tags their release and their are currently at version 2.7.18.5: https://github.com/ActiveState/cpython/tree/v2.7.18.5

Done: https://github.com/NixOS/nixpkgs/pull/203428
