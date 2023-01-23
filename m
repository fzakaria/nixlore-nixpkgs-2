From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby/nix-bundle-install: all packages with git sources are broken
Date: Mon, 23 Jan 2023 17:02:44 +0000
Message-ID: <212277.c1400678270@nixpkgs.nixlore.dev>
In-Reply-To: <212277@nixpkgs.nixlore.dev>
References: <212277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212277#issuecomment-1400678270
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe my issue is similar / caused by the same bug you are experiencing 

### Steps To Reproduce
Steps to reproduce the behavior:
Just trying to install bundix is broken.
1. `nix shell nixpkgs#bundix`

### Build log
```
https://gist.github.com/CorbanR/7e1ec1d6376dce2ea9348f0e015202e4

```

### Additional context
n/a

### Notify maintainers
Maintainers already notified .

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qvkzwk5awk8np49w7yd8alisl316l2dr-source`
```
