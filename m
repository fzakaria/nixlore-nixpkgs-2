From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 18:54:11 +0000
Message-ID: <145296.rc746891158@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746891158
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,75 @@
> [...]
> +    attrValues
> +    tryEval
> +  ;
> +  isAttr = types.attrs.check;
> +in
> +rec {
> +  /* Returns a list of maintainers from a package, empty list if inacessible
> +  */

Please follow the way it is documented in other `lib` files: https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L15-L23

The "Examples" part is specially useful to have a quick look on how this is supposed to work. Just avoid using any real nicknames, instead use something like "foo" as replacements.
