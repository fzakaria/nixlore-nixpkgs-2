From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] functiontrace: init at 0.3.7
Date: Thu, 06 Apr 2023 23:38:51 +0000
Message-ID: <222970.rc1160335851@nixpkgs.nixlore.dev>
In-Reply-To: <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
References: <222970@nixpkgs.nixlore.dev> <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222970#discussion_r1160335851
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-3bnxZFq1/D9ntwfv7O2YU6MnKEDWWIG4zX0e3cgCleg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    toml
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "functiontrace" ];

```

Add an import check for a basic test of functionality, since the package has no unit tests
