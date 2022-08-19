From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Update nodePackages with node2nix 1.10.0
Date: Fri, 19 Aug 2022 13:27:28 +0000
Message-ID: <146440.c1220682796@nixpkgs.nixlore.dev>
In-Reply-To: <146440@nixpkgs.nixlore.dev>
References: <146440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146440#issuecomment-1220682796
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this is blocking [fixing mongosh](https://github.com/NixOS/nixpkgs/issues/187337) and pretty much [all nodejs_16x packages](https://github.com/NixOS/nixpkgs/issues/132456).
> 
> It seems like it was approved but never merged, so this should be low-hanging fruit if the merge conflict isn't too difficult?

node2nix was already updated in #171195 as I understand it. This PR also regenerates a few of the packages not under `pkgs/development/node-packages`, but that may have already been done in separate PRs as well

I believe there are still some issues with node2nix and Node.js 16+ that will need to be fixed in [svanderburg/node2nix](https://github.com/svanderburg/node2nix) first before some of those packages will work correctly. Mostly https://github.com/svanderburg/node2nix/issues/236#issuecomment-1107138813 and https://github.com/svanderburg/node2nix/issues/293 I think
