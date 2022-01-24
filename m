From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 13:43:44 +0000
Message-ID: <156347.rc790755730@nixpkgs.nixlore.dev>
In-Reply-To: <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790755730
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, importlib-metadata
> +, watchdog
> +, packaging
> +, Babel
> +, mock
> +, pytestCheckHook
> +, pythonOlder
> +}:

```suggestion
# build time
, foo

# runtime
, bar

# tests
, baz
}:
```

It is open helpful to sort these inputs by their purpose, especially when the list gets longer.
