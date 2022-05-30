From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: fix mainProgram
Date: Mon, 30 May 2022 15:14:47 +0000
Message-ID: <175457.r989486143@nixpkgs.nixlore.dev>
In-Reply-To: <175457@nixpkgs.nixlore.dev>
References: <175457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175457#pullrequestreview-989486143
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you stick this in [here instead](https://github.com/nixos/nixpkgs/blob/d0c5f0c0b8063901b1067c7333ddf91280816cdf/pkgs/development/perl-modules/generic/default.nix#L32) so it works for all packages? `ham`, for example also has this problem:
```
ckie@cookiemonster ~/git/nixpkgs -> nix run .#ham
error: unable to execute '/nix/store/fscisamlq29ai5f96vbqjz6vcvz3m83d-perl5.34.1-ham-unstable-2020-09-09/bin/perl5.34.1-ham-unstable': No such file or directory
```
