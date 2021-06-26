From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 17:00:52 +0000
Message-ID: <128015.rc659192665@nixpkgs.nixlore.dev>
In-Reply-To: <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659192665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    branch = "prev3-develop";
> +    description = "Parallel AMR on Forests of Octrees";
> +    longDescription = ''
> +      The p4est software library provides algorithms for parallel AMR.
> +      AMR refers to Adaptive Mesh Refinement, a technique in scientific
> +      computing to cover the domain of a simulation with an adaptive mesh.
> +    '';
> +    homepage = "https://www.p4est.org/";

```suggestion
    homepage = "https://www.p4est.org/";
    downloadPage = "https://github.com/cburstedde/p4est.git";
```
