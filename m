From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.8.5 -> 13.9.4
Date: Fri, 19 Mar 2021 13:54:13 +0000
Message-ID: <116798.c802850185@nixpkgs.nixlore.dev>
In-Reply-To: <116798@nixpkgs.nixlore.dev>
References: <116798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116798#issuecomment-802850185
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Strange, the change went through smoothly for me. For what it's worth, I currently have this deployed on [http://gitlab.haskell.org](http://gitlab.haskell.org/).
> 
> 502 for me smile

I can confirm that this was unrelated to the upgrade and rather was simply due to a full disk. See the [post-mortem](https://mail.haskell.org/pipermail/ghc-devs/2021-March/019689.html).
