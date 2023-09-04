From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Review package examples from manual
Date: Mon, 04 Sep 2023 17:34:15 +0000
Message-ID: <253291.c1705567785@nixpkgs.nixlore.dev>
In-Reply-To: <253291@nixpkgs.nixlore.dev>
References: <253291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253291#issuecomment-1705567785
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of them are using `rec` instead of the `finalAttrs` pattern (I'm not sure what it's formally called), see https://github.com/NixOS/nixpkgs/blob/3c15feef7770eb5500a4b8792623e2d6f598c9c1/pkgs/tools/archivers/cpio/default.nix#L12
https://github.com/NixOS/nixpkgs/blob/3c15feef7770eb5500a4b8792623e2d6f598c9c1/pkgs/applications/misc/hello/default.nix#L10 

Seems that they aren't run through a formatter either.


I'm by no means an expert, but the first one looks good to me (except the `sha256` instead of `hash`). :)
