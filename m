From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 21:11:21 +0000
Message-ID: <166537.rc840020339@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.be1232ea2ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840020339
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/update.nix b/pkgs/development/compilers/graalvm/community-edition/update.nix
> @@ -0,0 +1,217 @@
> [...]
> +  "platform/arch2": {
> +  ...
> +  }
> +  }
> +*/
> +
> +let
> +  productJavaVersionGraalVersionSep = "|";

Nitpick: maybe rename this to `partSep` or `idSep` or just `sep`? Otherwise every time we add a new something to this string, we will need to rename this variable.
