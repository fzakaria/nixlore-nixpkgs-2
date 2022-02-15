From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: 4.1.0 -> 4.1.2
Date: Tue, 15 Feb 2022 23:18:04 +0000
Message-ID: <160224.c1040894676@nixpkgs.nixlore.dev>
In-Reply-To: <160224@nixpkgs.nixlore.dev>
References: <160224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160224#issuecomment-1040894676
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I mentioned [maximbaz's comment](https://github.com/NixOS/nixpkgs/pull/156112#issuecomment-1031973946) in the description of this PR. I thought that we can use a boolean function parameter at first. But the thing is we don't have separate dependencies for loader and driver. We have `vulkan-loader` vulkan dependency only and it is required by the wluma itself, so we can't gate any vulkan dependecies behind a boolean input

Ah, I see, thanks for the clarification. Upon closer inspection, I realized that what maximbaz was referring to was the fact that, in Arch, there were indeed two dependencies, one of which does not translate to NixOS' use case (vulkan-driver). In that case, there is nothing left do to for this PR as far as I'm aware.
