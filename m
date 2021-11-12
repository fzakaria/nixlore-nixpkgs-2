From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Fri, 12 Nov 2021 21:09:17 +0000
Message-ID: <145296.rc748586946@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r748586946
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,104 @@
> [...]
> +  isAttr = types.attrs.check;
> +in
> +rec {
> +  /* Return a list of maintainers from a package, empty list if inaccessible.
> +
> +     Example:
> +       listMaintainers pkgs.foo
> +       => [ { ... } ]

Can you expand the output of `{ ... }`. I know this is the way `nix repl` shows, but it would be interesting to see at least one entry expanded so we can see which fields this attrset possibly contains.
