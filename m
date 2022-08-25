From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uarmsolver: init at 0.2.4
Date: Thu, 25 Aug 2022 14:40:03 +0000
Message-ID: <188274.rc955054719@nixpkgs.nixlore.dev>
In-Reply-To: <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev> <188274.patch.f91bf752854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274#discussion_r955054719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +   rev = "${version}";
> +   sha256 = "17px69z0kw0z6cip41c45i6srbw56b0md92i9vbqyzinx8b75mzw";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  installPhase = ''
> +   install -D -t $out/bin uARMSolver

```suggestion
    install -D -t $out/bin uARMSolver
```

I just noticed some minor formatting problems. For nix files we use 2 spaces everywhere.
