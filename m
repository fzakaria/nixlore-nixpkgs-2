From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 13:14:25 +0000
Message-ID: <142950.rc736526525@nixpkgs.nixlore.dev>
In-Reply-To: <142950.patch.95f8a2931b5e@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.patch.95f8a2931b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736526525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuuu/default.nix b/pkgs/development/ocaml-modules/uuuu/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "uuuu";
> +    rev = "v${version}";
> +    sha256 = "1f16i68hfrx2d2k0wi3xrqqq8q42clqnrcjzq7ynic0xdhsnfv4i";
> +  };
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
