From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Tue, 23 Aug 2022 09:24:09 +0000
Message-ID: <187533.rc952372993@nixpkgs.nixlore.dev>
In-Reply-To: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r952372993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    black
> +    jinja2
> +    isort
> +  ];
> +in
> +buildPythonPackage {
> +  pname = "betterproto";
> +  inherit version;

```suggestion
}:

buildPythonPackage rec {
  pname = "betterproto";
  version = "2.0.0b5";

```

optional-dependencies mirror upstream extra dependencies and normally do not require extra documentation.
