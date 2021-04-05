From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Mon, 05 Apr 2021 15:25:45 +0000
Message-ID: <118588.rc607150837@nixpkgs.nixlore.dev>
In-Reply-To: <118588@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r607150837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_entry-points-selectable/default.nix b/pkgs/development/python-modules/backports_entry-points-selectable/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "backports.entry-points-selectable";
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    # pypi project name and tarball name differ
> +    pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;

```suggestion
    pname = "backports.entry_points_selectable"
```
