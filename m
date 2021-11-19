From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2020-12-07 -> unstable-2021-10-18
Date: Fri, 19 Nov 2021 00:14:42 +0000
Message-ID: <145395.c973532173@nixpkgs.nixlore.dev>
In-Reply-To: <145395@nixpkgs.nixlore.dev>
References: <145395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145395#issuecomment-973532173
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not notice anything alarming in the [commit log](https://gitlab.freedesktop.org/plymouth/plymouth/-/compare/c4ced2a2d70edea7fbb95274aa1d01d95928df1b...18363cd887dbfe7e82a2f4cc1a49ef9513919142) but I am not very familiar with the init code.

No, mostly the merge of the patch that I ended removing.




> Sorry, no experience with plymouth and NixOS.
> 
> AFAIUI the worst that would happen from not having the shutdown service is not showing plymouth during shutdown.

I tested and it does show a splash screen during the shutdown.

However, I noted that the spin animation finished too early (after it stopped animating, it still took quite sometime until the shutdown actually finished). This maybe a side-effect of the lack of the shutdown service.
