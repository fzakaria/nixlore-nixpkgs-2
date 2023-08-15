From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.vega: 3.6.0 -> 4.0.0; python310Packages.altair: 5.0.1 -> unstable-2023-08-12
Date: Tue, 15 Aug 2023 08:15:16 +0000
Message-ID: <249106.rc1294313378@nixpkgs.nixlore.dev>
In-Reply-To: <249106.patch.6696352d750e@nixpkgs.nixlore.dev>
References: <249106@nixpkgs.nixlore.dev> <249106.patch.6696352d750e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249106#discussion_r1294313378
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipytablewidgets/default.nix b/pkgs/development/python-modules/ipytablewidgets/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "ipytablewidgets";
> +  version = "0.3.1";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Same thing here
