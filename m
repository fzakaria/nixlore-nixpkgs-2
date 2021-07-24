From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sat, 24 Jul 2021 20:43:08 +0000
Message-ID: <131368.rc676042651@nixpkgs.nixlore.dev>
In-Reply-To: <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676042651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xplugd/default.nix b/pkgs/tools/X11/xplugd/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv
> +, xorg
> +, pkgconfig

aliases aren't allowed in nixpkgs
```suggestion
, pkg-config
```
