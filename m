From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Nixops builds when documentation is enabled
Date: Wed, 17 Mar 2021 21:27:03 +0000
Message-ID: <116668.c801454306@nixpkgs.nixlore.dev>
In-Reply-To: <116668@nixpkgs.nixlore.dev>
References: <116668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116668#issuecomment-801454306
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cab404 can you please check if you didn't do an accidental mixup of multiple nixpkgs versions? My first attempt to `nixops deploy --build-only` failed during evaluation (with a different error though) because of my `NIX_PATH`. By running `env NIX_PATH=nixpkgs=/nix/store/ki85w24ipk7czgqqr1n86h37y1by5hfx-source nixops deploy -d testconfig --build-only` (according to `nix develop -vv`, that's the store-path points to the nixpkgs input you're using) I managed to build your deployment.
> 
> The store-path I got was `/nix/store/5mvxgz2pjal8zyi7lvjy0qn146mlajab-nixops-machines` btw.

Looks promising, will try in a sec
