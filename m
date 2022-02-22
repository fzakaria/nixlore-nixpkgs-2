From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 22 Feb 2022 20:10:15 +0000
Message-ID: <161344.c1048170561@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1048170561
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > adding strictDeps = true to buildDunePackage is a good idea if there are not too many exceptions. Yes it would be better to set it to all packages touched by this PR, otherwise there is no way to check that what you changed is correct, and it would bitrot rapidly.
> 
> Might be possible to add it to `buildDunePackage` after we land this PR and fix up the packages that fails at that point.

looks good to me.
