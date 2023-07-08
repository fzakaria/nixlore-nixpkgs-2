From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.chadtree: add python dependencies
Date: Sat, 08 Jul 2023 18:54:18 +0000
Message-ID: <241834.rc1257335955@nixpkgs.nixlore.dev>
In-Reply-To: <241834.patch.7c5819f41e28@nixpkgs.nixlore.dev>
References: <241834@nixpkgs.nixlore.dev> <241834.patch.7c5819f41e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834#discussion_r1257335955
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvim-pp/default.nix b/pkgs/development/python-modules/pynvim-pp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pynvim
> +    setuptools
> +  ];
> +
> +  doCheck = true;
> +

I don't think that does anything
```suggestion
```
https://github.com/NixOS/nixpkgs/blob/3c7487575d9445185249a159046cc02ff364bff8/pkgs/development/interpreters/python/mk-python-derivation.nix#L218-L220
