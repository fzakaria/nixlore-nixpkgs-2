From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitit module: repair or drop
Date: Mon, 03 Apr 2023 10:47:31 +0000
Message-ID: <167034.c1494094301@nixpkgs.nixlore.dev>
In-Reply-To: <167034@nixpkgs.nixlore.dev>
References: <167034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167034#issuecomment-1494094301
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still see `nixos/modules/services/misc/gitit.nix` on master.

It was however excluded from evaluation in 4ee04d0f1a9e

Edit: wrong commit, that just added a space. 122d5e497e6df55f4b2e5c353bb2224b79cfd7b0. So it hasn't been evaluated since 2015… There's also some comments on that commit.
