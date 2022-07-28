From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Thu, 28 Jul 2022 15:55:13 +0000
Message-ID: <176783.c1198339442@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1198339442
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that unityhub is an electron app. My current attempt results in a `NODE_MODULE_VERSION` f mismatch from electron.
Here is my [gist](https://gist.github.com/GeorgesAlkhouri/38b6bc0b0eef63eec50d6ca04a672247).

I build it via `nix-build -E '((import <nixpkgs> {}).callPackage (import ./default.nix) { })' --keep-failed --no-out-link`.
