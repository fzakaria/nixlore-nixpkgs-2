From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sun, 01 Oct 2023 12:51:41 +0000
Message-ID: <258280.c1742071947@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1742071947
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, didn't know I can also trigger ofborg. This is good to know 👍 

Let's see if a rebuild on ghc962 helps here

@ofborg build haskell.packages.ghc962.ormolu

I also started a build of this branch on the IHP M1 build server at https://github.com/digitallyinduced/ihp/actions/runs/6370225675/job/17291191691
