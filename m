From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Thu, 03 Nov 2022 23:28:50 +0000
Message-ID: <199243.c1302787837@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1302787837
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The actual incentive here is to compile a list of packages that DO NEED fixing of this kind, which enables anyone interested in propagating the required changes upstream to do it in bulk with the provided list of items

This can be done without this PR.

> You could be that person too. 

lol, thanks. I think I've already been doing enough go maintenance in nixpkgs the last couple of years.

>  So, where's the downside?

The down side is the nixpkgs go maintainers getting stuck with a mess that needs to be cleaned up. Go packaging is bad enough as it is without adding another hack for a handful of packages.
