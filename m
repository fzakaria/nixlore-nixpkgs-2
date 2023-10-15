From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsilence: init at 1.0.9
Date: Sun, 15 Oct 2023 04:23:50 +0000
Message-ID: <258179.c1763267542@nixpkgs.nixlore.dev>
In-Reply-To: <258179@nixpkgs.nixlore.dev>
References: <258179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258179#issuecomment-1763267542
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am new to nixpkgs so I might have misunderstood something, but I am unsure that this applies to this package since it is a python library and therefore uses `python3.callPackage`.
> 
>     * [`master`/pkgs#category-hierarchy](https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2023-10-01T09%3A30%3A06Z#category-hierarchy)

It's possible to use `by-name` if you get all the python attrs from `python3Packages`
