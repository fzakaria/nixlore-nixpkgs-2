From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix is incomplete
Date: Wed, 30 Dec 2020 08:41:56 +0000
Message-ID: <106415.c752376377@nixpkgs.nixlore.dev>
In-Reply-To: <106415@nixpkgs.nixlore.dev>
References: <106415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106415#issuecomment-752376377
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked (I cross-compiled to `pkgsCross.remarkable1`) and after copying the closure, Nix ran, as before, and `nix-channel --update` works now. Thanks!

```
reMarkable: ~/ nix --version
nix (Nix) 2.4pre20201228_abbf9df
reMarkable: ~/ nix-channel --update
unpacking channels...
reMarkable: ~/
```
