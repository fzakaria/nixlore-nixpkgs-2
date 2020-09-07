From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: enable static build on musl
Date: Mon, 07 Sep 2020 21:47:55 +0000
Message-ID: <97376.c688519812@nixpkgs.nixlore.dev>
In-Reply-To: <97376@nixpkgs.nixlore.dev>
References: <97376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97376#issuecomment-688519812
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly command failed without your patch?

````
nix build .#pkgsStatic.dropbear
````

builds fine for me both on master and on checkout of your pull request, so I
don't understand difference.
