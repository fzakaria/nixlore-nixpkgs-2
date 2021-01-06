From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38Packages.cffi: fix tests
Date: Wed, 06 Jan 2021 01:18:21 +0000
Message-ID: <108531.c755013781@nixpkgs.nixlore.dev>
In-Reply-To: <108531@nixpkgs.nixlore.dev>
References: <108531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108531#issuecomment-755013781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `python3Packages.pandas` locally
```
[16:26:29] jon@nixos ~/projects/nixpkgs (fix-py38-cffi)
$ nix build -f . python3Packages.pandas
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
[13 built]
```
