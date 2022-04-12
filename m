From: "linminhtoo" <linminhtoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Tue, 12 Apr 2022 15:33:39 +0000
Message-ID: <166335.c1096882806@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1096882806
X-GitHub-Login: linminhtoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks. disabling `services.printing`  does fix the issue for now. 

> @linminhtoo the fix is not available yet on `cache.nixos.org`. When I try to use this patch myself (cloning nixpkgs or using the above overlay), it triggers a huge recompilation... so it's not usable...
> 
> So you can:
> 
> * wait for `nixos-unstable` to be updated with the patch
> * temporarily disable `services.printing` (which is probably what depends on this package)
