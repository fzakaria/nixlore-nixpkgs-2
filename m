From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Thu, 16 Mar 2023 15:29:54 +0000
Message-ID: <220341.c1472202418@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1472202418
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The broader issue is there are (many?) more packages than just jax that break in this way. I had already mentioned [gpflow](https://github.com/SomeoneSerge/pkgs/blob/master/pkgs/gpflow.nix), I have just observed the same with [geoopt](https://github.com/SomeoneSerge/pkgs/blob/master/pkgs/geoopt.nix). How do other people figure out that they need to rebuild scipy?
