From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.50.1->2.0.0
Date: Wed, 25 Oct 2023 11:33:26 +0000
Message-ID: <249574.c1779067491@nixpkgs.nixlore.dev>
In-Reply-To: <249574@nixpkgs.nixlore.dev>
References: <249574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249574#issuecomment-1779067491
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg eval
> 
> I'm requesting a fresh ofborg eval since this one is a bit stale. Otherwise this change looks fine to me if someone can confirm it works
> 
> > Backport to release-23.05 would be appreciated
> 
> Is this a breaking change? If it's already broken on release-23.05 we can probably still backport even if it is technically breaking, but it might be best to get a RM's blessing if it is and if you still want it backported

I'm on unstable now so I don't mind too much; when I was on 23.05 it was broken as well, so I think I mentioned a backport because of that. But, there are technically breaking changes, per the 2.0.0 release note. Since the package is broken on the current version, maybe the 23.05 release package should be marked as broken if we don't want to push a breaking change? 

> ```
> "Breaking" changes:
> * Remove distcc support (was already disabled by default since
>  crossdirect had been added in 2019)
> * Remove --no-crossdirect argument
> * flasher: remove long deprecated flash_system alias
> * flasher: set default fastboot rootfs partition to userdata
> ```
