From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Tue, 21 Sep 2021 11:42:55 +0000
Message-ID: <136902.c923900951@nixpkgs.nixlore.dev>
In-Reply-To: <136902@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#issuecomment-923900951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How did you generate those hashes?
> 
> nix-prefetch-url, is something wrong with them?

Yeah, that is wrong. fetchpatch does some normalisation so they need to be updated.
