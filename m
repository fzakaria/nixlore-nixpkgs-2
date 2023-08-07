From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.porto: init at 0.0.2
Date: Mon, 07 Aug 2023 21:18:18 +0000
Message-ID: <202996.rc1286392386@nixpkgs.nixlore.dev>
In-Reply-To: <202996.rc1032756412@nixpkgs.nixlore.dev>
References: <202996@nixpkgs.nixlore.dev> <202996.rc1032756412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202996#discussion_r1286392386
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/porto/default.nix b/pkgs/development/python-modules/porto/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, gobject-introspection
> +, wrapGAppsHook
> +}:
> +
> +# Added as a python package instead of an application
> +# because in this way it can be easily added to a python environment
> +# like this: python3.withPackages (p: with p; [ numpy porto ])
> +# and I think in general this is easier to compose

@chuangzhu ^
