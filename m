From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec: init at ???
Date: Mon, 28 Mar 2022 14:26:12 +0000
Message-ID: <165954.rc836492608@nixpkgs.nixlore.dev>
In-Reply-To: <165954.rc836427414@nixpkgs.nixlore.dev>
References: <165954@nixpkgs.nixlore.dev> <165954.rc836427414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165954#discussion_r836492608
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv
> +, lib
> +, buildFHSUserEnv
> +, parsecDrv ? null

> I don't see much value on this, considering that we already have things like `overrideAttrs`.

The problem here is that it has three stages

With overrideAttrs with two stages you can override both stages but with three you can't override the first one
