From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visidata on macOS fails from ftpfs.py test
Date: Mon, 19 Oct 2020 12:45:52 +0000
Message-ID: <100595.c712131843@nixpkgs.nixlore.dev>
In-Reply-To: <100595@nixpkgs.nixlore.dev>
References: <100595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100595#issuecomment-712131843
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've not been able to test it as `nix-build -A python38Packages.fonttools` from the root nixpkg checkout fails:

Is that on master? You might want to checkout `nixpkgs-unstable` - the problem you quote seems to be the main reason `nixpkgs-unstable` hasn't been bumped up to a more recent version yet.

https://hydra.nixos.org/build/128672564/nixlog/1
