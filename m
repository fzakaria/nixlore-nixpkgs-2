From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Fri, 01 Jan 2021 22:27:23 +0000
Message-ID: <108170.c753395835@nixpkgs.nixlore.dev>
In-Reply-To: <108170@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#issuecomment-753395835
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello community,
> > I see that my fix is breaking this line [https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L395](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix?rgh-link-date=2021-01-01T21%3A49%3A30Z#L395). I am not that advanced in Nix. Could you please help on correcting that part?
> 
> You removed openssl from inputs and the function there still calls it with openssl. I think you need to remove openssl there but I am not sure if your PR is correct otherwise.

Thank you for the explanation. I will need to correct the commit so that it can take both coreutils and perl as input parameters while still using buildPackages for mingw build.
