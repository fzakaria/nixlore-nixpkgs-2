From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Thu, 27 May 2021 07:02:15 +0000
Message-ID: <124557.rc640341361@nixpkgs.nixlore.dev>
In-Reply-To: <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev> <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#discussion_r640341361
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/scikit-hep/scikit-hep-testdata";
> +    description = "A common package to provide example files (e.g., ROOT) for testing and developing packages against.";

No period at the end, see https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes

```suggestion
    description = "Common package to provide example files (e.g., ROOT) for testing and developing packages against";
```
