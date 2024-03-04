From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 04 Mar 2024 21:33:40 +0000
Message-ID: <250020.rc1511827900@nixpkgs.nixlore.dev>
In-Reply-To: <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1511827900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +    fasteners
> +    future
> +    jinja2
> +    patch-ng
> +    pluginbase
> +    pygments
> +    pyjwt
> +    pylint # Not in `requirements.txt` but used in hooks, see https://github.com/conan-io/conan/pull/6152

Can't we update to 1.21.0 to get that PR in?
