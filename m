From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Fri, 13 May 2022 06:19:21 +0000
Message-ID: <147986.c1125695610@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-1125695610
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyway riscv support is not part of this pr as it requires additional patching.
> 
> I'm doubly confused then haha. Anyway, I'll go ahead and do just that then.

You can simply grab the patch from our Arch Linux friends: https://github.com/felixonmars/archriscv-packages/tree/master/firefox, disable LTO and get a working firefox out of the box.
