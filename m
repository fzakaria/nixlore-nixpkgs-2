From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Tue, 01 Dec 2020 22:16:40 +0000
Message-ID: <105615.rc533757973@nixpkgs.nixlore.dev>
In-Reply-To: <105615.rc533746804@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.rc533746804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r533757973
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -13,7 +13,7 @@
>  , pari
>  , gmp
>  , gfan
> -, python2
> +, python

> Do you think it would be less confusing to rename default.nix's python variable to python3 and pass that along instead?

Maybe, as searching `/python[^3]/` is the most easy-to-come-up-with way when one want to find targets for the Python 3 migration.
