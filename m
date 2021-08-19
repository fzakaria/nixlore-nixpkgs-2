From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing httpie fails on MacOS Big Sur 11.4
Date: Thu, 19 Aug 2021 04:03:48 +0000
Message-ID: <130929.c901591818@nixpkgs.nixlore.dev>
In-Reply-To: <130929@nixpkgs.nixlore.dev>
References: <130929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130929#issuecomment-901591818
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see issues on macOS (and I always have it installed as part of my list of packages).

``` shell
$ nix-env -iA nixpkgs.httpie
installing 'httpie-2.4.0'
building '/nix/store/28d03vc216x8mzw6m6wb1x7akwzx5k2b-user-environment.drv'...
created 3179 symlinks in user environment

$ nix-env -iA unstable.httpie
replacing old 'httpie-2.4.0'
installing 'httpie-2.4.0'
building '/nix/store/hx93b3y4g335kaqd443lv6vix0436i0w-user-environment.drv'...
created 3178 symlinks in user environment

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(smancill): `"nixpkgs-21.05pre294009.7bbafa9a3c9, unstable-21.11pre309670.253aecf69ed"`
 - nixpkgs: `/Users/smancill/.nix-defexpr/channels/nixpkgs`
```
