From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tezos-*: init at 8.3
Date: Wed, 21 Jul 2021 16:28:16 +0000
Message-ID: <130640.rc674147333@nixpkgs.nixlore.dev>
In-Reply-To: <130640.rc673992088@nixpkgs.nixlore.dev>
References: <130640@nixpkgs.nixlore.dev> <130640.rc673992088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130640#discussion_r674147333
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos/protocol-demo-noops.nix b/pkgs/development/ocaml-modules/tezos/protocol-demo-noops.nix
> @@ -0,0 +1,18 @@
> [...]
> +}:
> +
> +buildDunePackage {
> +  pname = "tezos-protocol-demo-noops";
> +  inherit (tezos-stdlib) version src useDune2 preBuild doCheck;
> +
> +  propagatedBuildInputs = [
> +    tezos-protocol-compiler

Yes, I think the name is misleading, it's just a library
