From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 14:03:32 +0000
Message-ID: <156312.c1020133028@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020133028
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>  rec {
> ```

This is redundant. It's generally a good idea not to use it, especially in places where you can access the same values through a "fixed point" like the flake `self` argument or an overlay's `final` argument.
