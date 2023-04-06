From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] functiontrace: init at 0.3.7
Date: Thu, 06 Apr 2023 23:36:23 +0000
Message-ID: <222970.rc1160334988@nixpkgs.nixlore.dev>
In-Reply-To: <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
References: <222970@nixpkgs.nixlore.dev> <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222970#discussion_r1160334988
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, toml

```suggestion
, setuptools
, toml
```

Binding required for above review comment
