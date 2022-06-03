From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Fri, 03 Jun 2022 03:14:46 +0000
Message-ID: <175879.c1145543469@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1145543469
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that that change will take a bit to get to master, do you think it would make sense to set `WERROR = no` for just the zen kernel in the meantime? Or even just revert https://github.com/NixOS/nixpkgs/commit/208fd4f17325cf506eea151e3614ae2081fa8b6c and move it to staging so that it gets merged when the `WERROR` change does?

I'm asking because—while it's not too much trouble to add patches to my personal NixOS configuration—right now the zen kernel is broken for everyone, and so it might be a good idea to get it back to a working state in the meantime.

I'm not sure how many people use the zen kernel though, it seems to be not very many, and so if it's better to just leave it as-is for a bit that's fine too; I don't really know how such things are usually handled in nixpkgs and am trying to learn. :)
