From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: remove duplicated pkgconfig
Date: Sat, 20 Mar 2021 09:31:23 +0000
Message-ID: <116594.c803279189@nixpkgs.nixlore.dev>
In-Reply-To: <116594@nixpkgs.nixlore.dev>
References: <116594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116594#issuecomment-803279189
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `sage` ([build logs](https://nix-cache.s3.amazonaws.com/log/vgrnvz6ixl5pr6y69va8rxnn8mm4c0z6-python3.8-sagelib-9.2.drv), but note that this also failed on ofBorg before you committed it). The `pkgconfig` you removed lives at `pkgs/development/python-modules/pkgconfig`, it's not the alias to `pkg-config`. Please tag the sage maintainers on sage changes.

cc @omasanori @timokau @7c6f434c
