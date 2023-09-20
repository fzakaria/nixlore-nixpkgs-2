From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Wed, 20 Sep 2023 18:57:22 +0000
Message-ID: <256153.c1728272711@nixpkgs.nixlore.dev>
In-Reply-To: <256153@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#issuecomment-1728272711
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Needs tests
> 
> Where should I put them?

In the same dir, check how the fetchers in `pkgs/test/default.nix` do it,
and check what they do in `all-packages.nix` to add the tests to the functions
