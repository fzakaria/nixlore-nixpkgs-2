From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Thu, 01 Aug 2024 21:58:34 +0000
Message-ID: <175297.c2264083044@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-2264083044
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now be working by setting the `withSubmodules` option on the pico-sdk that should be available in recent nixos unstable.

I made an [example project](https://github.com/hzeller/rp2040-nix-template) for my own experiments that shows how that would look like:

https://github.com/hzeller/rp2040-nix-template/blob/f35e2b8090f86070937b7880bbc795fe66896bad/shell.nix#L5-L7
