From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: package studio version
Date: Sun, 03 Apr 2022 06:55:35 +0000
Message-ID: <166902.c1086789808@nixpkgs.nixlore.dev>
In-Reply-To: <166902@nixpkgs.nixlore.dev>
References: <166902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166902#issuecomment-1086789808
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an extra Resolve Studio license and I would be happy to make that available to a maintainer if that is helpful.

I have corresponded with support about the license mechanism. Each license can be used to activate two installations of Studio at one time. It is important to de-activate an installation before deleting it so that the license server knows how many installations are active and can continue to activate new ones. Support can reset a license if the activated copies were lost somehow but they are cautious about this due to past abuse.

I have found that license activation needs to write files into the resolve installation directory. This will require support in the Nix package (as discussed on the comment referenced above.) Support told me that other operations will also require writing to the resolve directory e.g. installation of new LUTs.

They are not interested in making changes to Resolve to accommodate non-CentOS users at this time. In the future they are considering a more distro-agnostic strategy but not for today.
