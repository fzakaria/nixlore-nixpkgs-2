From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svkbd: init at 0.3
Date: Wed, 31 Mar 2021 20:13:58 +0000
Message-ID: <118167.rc605190265@nixpkgs.nixlore.dev>
In-Reply-To: <118167.patch.2fab56654ba1@nixpkgs.nixlore.dev>
References: <118167@nixpkgs.nixlore.dev> <118167.patch.2fab56654ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118167#discussion_r605190265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/svkbd/default.nix b/pkgs/applications/accessibility/svkbd/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, pkg-config
> +, xlibs
> +, layout ? null
> +, patches ? [ ]

Other suckless packages use
```suggestion
, patches ? null
```
Does that make a difference?
