From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairomm_1_16: fix darwin build
Date: Fri, 14 May 2021 21:41:15 +0000
Message-ID: <123020.c841517297@nixpkgs.nixlore.dev>
In-Reply-To: <123020@nixpkgs.nixlore.dev>
References: <123020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123020#issuecomment-841517297
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, could this be related to the darwin sandbox? My local build was without sandboxing.
> 
> If so, is it crude if we just disable tests on darwin?

It looks like sandboxing related to me as well. There is no policy for this that I know of (but it would be nice if someone could file an issue to start the discussion). If it builds without sandbox, I would not disable tests and leave it with a broken sandboxed build for now.
