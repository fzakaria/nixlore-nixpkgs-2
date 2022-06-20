From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 20 Jun 2022 08:52:53 +0000
Message-ID: <176557.rc901416432@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc901223670@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc901223670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r901416432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/name.nix b/nixos/lib/testing/name.nix
> @@ -0,0 +1,7 @@
> +{ lib, ... }:
> +{
> +  options.name = lib.mkOption {
> +    description = "The name of the test.";

If there's fewer than one sentence, it doesn't need a period. That makes sense, but the real problem is that I didn't write documentation for this option. The only info I added was "this option is part of the test somehow".

It's basically filler, like those cringy generated accessor docs you may find in some Java code.
