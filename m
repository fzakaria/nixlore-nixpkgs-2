From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-lsp-server: make some dependencies optional
Date: Sun, 22 Aug 2021 14:06:25 +0000
Message-ID: <135276.rc693507531@nixpkgs.nixlore.dev>
In-Reply-To: <135276.patch.3e3938a6650e@nixpkgs.nixlore.dev>
References: <135276@nixpkgs.nixlore.dev> <135276.patch.3e3938a6650e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135276#discussion_r693507531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -22,8 +22,21 @@
> [...]
> +, withFlake8 ? true
> +, withMccabe ? true
> +, withPycodestyle ? true
> +, withPydocstyle ? true
> +, withPyflakes ? true
> +, withPylint ? true
> +, withRope ? true
> +, withYapf ? true

Those are a lot of options. I doubt anyone will test any combination of them. Why do we want them at all? Is there a good reason you want to disable one?
