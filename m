From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixjson: init at 1.1.1
Date: Sat, 05 Dec 2020 19:25:47 +0000
Message-ID: <106004.rc536877498@nixpkgs.nixlore.dev>
In-Reply-To: <106004.r545643577@nixpkgs.nixlore.dev>
References: <106004@nixpkgs.nixlore.dev> <106004.r545643577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106004#discussion_r536877498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -6,12 +6,12 @@
> [...]
>      libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;
>    };
>  in
>  import ./node-packages.nix {
>    inherit (pkgs) fetchurl fetchgit;
>    inherit nodeEnv;
> -}
> +}

Please revert the changes in this file.
