From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.hepunits: init at 2.2.0
Date: Tue, 29 Mar 2022 23:50:55 +0000
Message-ID: <166299.rc837997632@nixpkgs.nixlore.dev>
In-Reply-To: <166299.patch.55ea018afa66@nixpkgs.nixlore.dev>
References: <166299@nixpkgs.nixlore.dev> <166299.patch.55ea018afa66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166299#discussion_r837997632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-6A5hb+8oF/PGbHXcDkHtJjYkiMzgX5Stz977jgXry1g=";
> +  };
> +  nativeBuildInputs = [
> +    # Otherwise version 0.0.0 is written to .dist-info directory and no error
> +    # is shown (but building with this package as a dependency fails), see:
> +    # https://github.com/scikit-hep/hepunits/issues/19#issuecomment-669343694

```suggestion
```
same as particle
