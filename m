From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocamlPackages.tezos-*: 8.3 -> 10.2
Date: Mon, 04 Oct 2021 13:53:05 +0000
Message-ID: <134424.rc721386937@nixpkgs.nixlore.dev>
In-Reply-To: <134424.rc717472857@nixpkgs.nixlore.dev>
References: <134424@nixpkgs.nixlore.dev> <134424.rc717472857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134424#discussion_r721386937
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hashcons/default.nix b/pkgs/development/ocaml-modules/hashcons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo   = "ocaml-${pname}";
> +    rev    = "d733325eeb55878bed285120c2c088daf78f0e2b";
> +    sha256 = "0h4pvwj34pndaw3pajkhl710ywwinhc9pqimgllfmkl37wz2d8zq";
> +  };
> +
> +  useDune2 = true;
> +
> +  postPatch = "ls";

Yes, sorry
