From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:21:50 +0000
Message-ID: <177530.rc913684664@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.cbbc584a70a8@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.cbbc584a70a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913684664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qmake2cmake/default.nix b/pkgs/development/python-modules/qmake2cmake/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, networkx
> +, xdg
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "qmake2cmake";
> +  version = "1.0.1-unstable-2022-06-24";

```suggestion
  version = "unstable-2022-06-24";
```
