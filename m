From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyro-ppl: fix build, unmark as broken
Date: Thu, 19 Nov 2020 17:58:07 +0000
Message-ID: <104269.rc527087749@nixpkgs.nixlore.dev>
In-Reply-To: <104269.patch.7baebaa4aa67@nixpkgs.nixlore.dev>
References: <104269@nixpkgs.nixlore.dev> <104269.patch.7baebaa4aa67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104269#discussion_r527087749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-api/default.nix b/pkgs/development/python-modules/pyro-api/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    python -c 'import pyroapi'
> +  '';
> +
> +  meta = {
> +    description = "Generic API for dispatch to Pyro backends.";
> +    homepage = "http://pyro.ai";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ georgewhewell ];

You are missing platforms.
