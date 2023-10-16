From: "ejiek" <ejiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Mon, 16 Oct 2023 09:15:11 +0000
Message-ID: <197325.c1764057917@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1764057917
X-GitHub-Login: ejiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully used the module by @Majiir for some time now (thanks for sharing it ).

There is a braking change though.
Since https://github.com/NixOS/nixpkgs/pull/257458 `nixpkgs.config` is not welcomed in config when pkgs is used.
Unfortunately, I don't understand this module well enough to update it.
So just bringing here that it might no longer work.
