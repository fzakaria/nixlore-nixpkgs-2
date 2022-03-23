From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 03:23:02 +0000
Message-ID: <165226.rc832812324@nixpkgs.nixlore.dev>
In-Reply-To: <165226.patch.28994abc0fd7@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.patch.28994abc0fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832812324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "dask";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-/BTsxQSiVQrihrCa9DE7pueyg3aPAdjd/Dt4dpUwdtM=";
> +  };
> +
> +  # Needed by tests
> +  HOME = "/tmp";

```suggestion
  HOME = "$TMPDIR";
```
Also please move to preCheck with export.
