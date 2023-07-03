From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Mon, 03 Jul 2023 13:32:42 +0000
Message-ID: <240183.rc1250903317@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1250903317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  propagatedBuildInputs = [
> +    msprime
> +    tskit
> +    numpy
> +  ];
> +
> +  doCheck = false;
> +  # Requires non-packaged software SLiM

```suggestion
  # Requires non-packaged software SLiM
  doCheck = false;
```
