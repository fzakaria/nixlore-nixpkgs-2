From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:26:17 +0000
Message-ID: <146430.rc752467159@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.836ba699decf@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.836ba699decf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752467159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkgs.rustc
> +    pkgs.cargo
> +    setuptools-rust
> +    rustPlatform.cargoSetupHook
> +  ];
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = [
```
