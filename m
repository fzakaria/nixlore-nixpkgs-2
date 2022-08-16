From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix adding xdg-open to PATH
Date: Tue, 16 Aug 2022 16:29:10 +0000
Message-ID: <186982.c1216872176@nixpkgs.nixlore.dev>
In-Reply-To: <186982@nixpkgs.nixlore.dev>
References: <186982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186982#issuecomment-1216872176
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost wonder if we should have someway to describe a package that depends on a something being in `$PATH` / requires a file to exist, without hardcoding a specific implementation.

Then something like `nixos-rebuild` should throw an error if you didn't add a package that satisfied the requirements.
