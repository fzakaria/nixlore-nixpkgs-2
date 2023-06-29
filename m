From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 15:58:12 +0000
Message-ID: <220486.c1613456973@nixpkgs.nixlore.dev>
In-Reply-To: <220486@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#issuecomment-1613456973
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @yvan-sraka Should this be named `libblst` or `blst` ?
> 
> Let's keep `libblst`, is there some naming convention in nixpkgs I should be aware of?

No, not at all.

If we use `libblst`, then the `pname` should be `libbst` as well.

I just wanted to clarify that.

Also, quoting @SuperSandro2000 now: 

> if the project is called blst then the package name is blst

So, you really need to adjust something. IMHO, we would use `blst`.
