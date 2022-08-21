From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cairo-lang: init at 0.9.1
Date: Sun, 21 Aug 2022 02:49:36 +0000
Message-ID: <187319.rc950777150@nixpkgs.nixlore.dev>
In-Reply-To: <187319.patch.77c00d716d40@nixpkgs.nixlore.dev>
References: <187319@nixpkgs.nixlore.dev> <187319.patch.77c00d716d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187319#discussion_r950777150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairo-lang/default.nix b/pkgs/development/python-modules/cairo-lang/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cairo-lang";
> +  version = "0.9.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/starkware-libs/cairo-lang/releases/download/v${version}/${pname}-${version}.zip";

```suggestion
    url = "https://github.com/starkware-libs/cairo-lang/releases/download/v${version}/cairo-lang-${version}.zip";
```
