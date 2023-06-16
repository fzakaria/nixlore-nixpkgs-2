From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Fri, 16 Jun 2023 08:55:52 +0000
Message-ID: <224144.rc1231979457@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1168328593@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1168328593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1231979457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, pydot
> +, pygraphviz
> +, shapely
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "visions";
> +  # latest release (Dec 2021) requires barely used 1.8GB `tangled-up-in-unicode` packae

```suggestion
  # latest release (Dec 2021) requires barely used 1.8GB `tangled-up-in-unicode` package
```
