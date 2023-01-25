From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 17:48:20 +0000
Message-ID: <212282.rc1086967297@nixpkgs.nixlore.dev>
In-Reply-To: <212282.rc1086750168@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev> <212282.rc1086750168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#discussion_r1086967297
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pkg-config-packages.nix b/pkgs/top-level/pkg-config-packages.nix
> @@ -0,0 +1,202 @@
> +/* A set of aliases to be used in generated expressions.
> +
> +   In case of ambiguity, this will pick a sensible default.

 - https://github.com/NixOS/nixpkgs/issues/212290
