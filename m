From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Tue, 14 Mar 2023 19:50:41 +0000
Message-ID: <150801.c1468730202@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-1468730202
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius First of all, I'm also interested in this (in fact I'm using something similar as overlay for my personal infrastructure). Since it doesn't seem that @abbradar is that active these days I'd suggest the following approach:

Awesome!

> * rebase to resolve all conflcits
> * ensure that it builds fine on darwin (see [postgresql: support JIT compilation for version >= 11 #124804 (comment)](https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-851026202))
> * Reuse the testcases of https://github.com/NixOS/nixpkgs/pull/124804/files#diff-3a42b48b7f16bcd385b7dd58ce1ee44bfa2826cf7218faef19bb034945eda68b
> * get some feedback from @marsam if that's OK after that.

Got it.

> I think the increase in closure size is OK since it's just an opt-in feature. However @dasJ do you still use the code from [#124804 (comment)](https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-864616931)? Perhaps we could use that in here as well to get a bit of closure size reduction.

> Do you want to take care of that? Otherwise I can try to do that soonish (though I'm kinda involved with exams these days).

I cannot take care of anything yet but I am open to reviewing :).
