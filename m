From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] octave: 7.3.0 -> 8.1.0
Date: Sun, 26 Mar 2023 13:34:42 +0000
Message-ID: <223237.c1484098326@nixpkgs.nixlore.dev>
In-Reply-To: <223237@nixpkgs.nixlore.dev>
References: <223237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223237#issuecomment-1484098326
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * octavePackages.database
> 
> * octavePackages.image-acquisition
> 
> * octavePackages.level-set
> 
> * octavePackages.parallel
> 
> * octavePackages.sparsersb
> 
> * octavePackages.tisean

According to `hydra-check` these are all new build failures, except for `sparsersb`.

It's very tempting to merge this never the less.. Perhaps they should be marked as broken? What do you think @KarlJoad ?
