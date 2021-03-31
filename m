From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svkbd: init at 0.3
Date: Wed, 31 Mar 2021 22:31:17 +0000
Message-ID: <118167.rc605261672@nixpkgs.nixlore.dev>
In-Reply-To: <118167.rc605190510@nixpkgs.nixlore.dev>
References: <118167@nixpkgs.nixlore.dev> <118167.rc605190510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118167#discussion_r605261672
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

But then again, that would fail quietly in some cases, so I think it should be left as is.
