From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.textshaping on aarch64-darwin
Date: Wed, 26 Apr 2023 06:19:59 +0000
Message-ID: <228250.c1522848651@nixpkgs.nixlore.dev>
In-Reply-To: <228250@nixpkgs.nixlore.dev>
References: <228250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228250#issuecomment-1522848651
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fribidi is already an input: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L625

Seems to work fine on aarch64 linux, and other fribidi packages work fine on darwin, so I don't see anything obvious. I don't have a mac sadly so hard to work on this.
