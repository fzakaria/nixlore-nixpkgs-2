From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 10:25:57 +0000
Message-ID: <233506.rc1208497403@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208497403
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ ( if stdenv.hostPlatform.is32bit then "" else gcc_multi ) ];
> +
> +  meta = with lib; {
> +    description = "Open source program for Bayesian modelling based on MCMC";
> +    homepage = "https://www.mrc-bsu.cam.ac.uk/software/bugs/openbugs/";
> +    maintainers = with maintainers; [ andresnav ];
> +    license = licenses.gpl3Only;
> +    platforms = [ "i686-linux" "x86_64-linux" ];

```suggestion
    platforms = [ "i686-linux" ];
```
