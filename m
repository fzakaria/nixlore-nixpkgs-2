From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvis: init at 2021-04-29
Date: Wed, 23 Jun 2021 08:37:30 +0000
Message-ID: <127811.rc656882298@nixpkgs.nixlore.dev>
In-Reply-To: <127811.patch.d544b7bc8692@nixpkgs.nixlore.dev>
References: <127811@nixpkgs.nixlore.dev> <127811.patch.d544b7bc8692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127811#discussion_r656882298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvis/default.nix b/pkgs/development/python-modules/pyvis/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "4c521302abf9725dcbe7f59962baf85360b2718d";
> +    sha256 = "sha256-DYbHQpxtSfiLbzmBGclym/ChM0WLBzSEC/3phDTtGY8=";
> +  };
> +
> +  patches = [
> +    # Remove when https://github.com/WestHealth/pyvis/pull/101 is merged.
> +    (fetchpatch {
> +      url = "https://github.com/WestHealth/pyvis/pull/101/commits/158a34de45f970b17ffd746c6e705b89128e2445.patch";

```suggestion
      url = "https://github.com/WestHealth/pyvis/commit/158a34de45f970b17ffd746c6e705b89128e2445.patch";
```
