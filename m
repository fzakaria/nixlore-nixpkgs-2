From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Mon, 03 Jan 2022 15:01:58 +0000
Message-ID: <152859.c1004150785@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1004150785
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also not rule out that this was an issue with builders, as there was other weird stuff happening like derivations failing in

E. g. <https://hydra.nixos.org/build/162562802/nixlog/2>:
```
build input N does not exist
builder for '/nix/store/rgjx3dwfnwdhjrvr44avv0fyrmivs9ja-git-brunch-1.5.1.0.drv' failed with exit code 1
```
I wonder if something went wrong with the filesystem backing the nix store?
