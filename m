From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia-designer: init at 2020.4.1
Date: Thu, 26 Nov 2020 21:13:03 +0000
Message-ID: <92093.rc531225670@nixpkgs.nixlore.dev>
In-Reply-To: <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
References: <92093@nixpkgs.nixlore.dev> <92093.patch.506492df9cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92093#discussion_r531225670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/designer.nix b/pkgs/development/web/insomnia/designer.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchurl {
> +    url =
> +      "https://github.com/Kong/insomnia/releases/download/designer@${version}/Insomnia.Designer-${version}.deb";
> +    sha256 = "06jarli3n6anx3hqdwvs1j9cim0dfw59zvhdf6dhp8kgps7z3aq7";
> +  };
> +
> +  nativeBuildInputs =
> +    [ autoPatchelfHook dpkg makeWrapper gobject-introspection wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper gobject-introspection wrapGAppsHook ];
```
