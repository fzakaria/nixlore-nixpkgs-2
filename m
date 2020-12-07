From: "LaloHao" <LaloHao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.binary-search: unbreak and patch
Date: Mon, 07 Dec 2020 21:46:49 +0000
Message-ID: <104426.c740199329@nixpkgs.nixlore.dev>
In-Reply-To: <104426@nixpkgs.nixlore.dev>
References: <104426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104426#issuecomment-740199329
X-GitHub-Login: LaloHao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up adding compiler flags instead of overriding the whole main, it seems so keep working for old ghc versions + the new ones who used to break
https://github.com/LaloHao/binary-search/tree/fix/ghc882

But there seems to be a a request already on the original repo https://github.com/nushio3/binary-search/pull/3, from September 29

Should we wait?
