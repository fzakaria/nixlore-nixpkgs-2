From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Fri, 12 Nov 2021 16:29:38 +0000
Message-ID: <145296.rc748423852@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r748423852
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  Example:
> +    listMaintainers pkgs.foo
> +    => [ { ... } ]
> +    listMaintainers pkgs.bar
> +    => [ ]
> +    listMaintainers {}
> +    => error: listMaintainers must receive a package

Sorry, this is still wrong. Instead of trying to explain (since I am causing more confusion), please just follow this example here: https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L15-L23
