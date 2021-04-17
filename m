From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update elpi
Date: Sat, 17 Apr 2021 15:29:16 +0000
Message-ID: <119547.rc615268096@nixpkgs.nixlore.dev>
In-Reply-To: <119547.patch.69dd770b6758@nixpkgs.nixlore.dev>
References: <119547@nixpkgs.nixlore.dev> <119547.patch.69dd770b6758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119547#discussion_r615268096
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -5,6 +5,7 @@
>  with lib;
>  let fetched = import ../../../build-support/coq/meta-fetch/default.nix
>    {inherit lib stdenv fetchzip; } ({
> +    release."1.13.1".sha256 = "12a9nbdvg9gybpw63lx3nw5wnxfznpraprb0wj3l68v1w43xq044";

Why isn’t it the default version (the one mentioned on line 3 of this file)?
