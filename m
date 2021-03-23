From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix Qt wrapping
Date: Tue, 23 Mar 2021 11:40:33 +0000
Message-ID: <117333.c804833572@nixpkgs.nixlore.dev>
In-Reply-To: <117333@nixpkgs.nixlore.dev>
References: <117333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117333#issuecomment-804833572
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. In `all-packages.nix`, it should say `libsForQt5` instead of `libsForQt514` I think.

That's in the `release-20.09` branch, this PR is against `master` which has `libsForQt5`.

Edit: The version in `release-20.09` is also outdated and apparently incompatible with Qt 5.15, hence the pinning to Qt 5.14. Looks like this bump wasn't backported to stable: #104431
