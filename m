From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reedsolo: init at 1.5.4
Date: Sun, 15 Nov 2020 22:35:22 +0000
Message-ID: <103615.rc523824280@nixpkgs.nixlore.dev>
In-Reply-To: <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
References: <103615@nixpkgs.nixlore.dev> <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103615#discussion_r523824280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reedsolo/default.nix b/pkgs/development/python-modules/reedsolo/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ cython ];
> +
> +  checkInputs = [ nose ];
> +  checkPhase = "nosetests";
> +
> +  meta = with stdenv.lib; {
> +    description = "A pure-python universal errors-and-erasures Reed-Solomon Codec";

NIT: description is already in context of a package; articles aren't really needed.
```suggestion
    description = "Pure-python universal errors-and-erasures Reed-Solomon Codec";
```
