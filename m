From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpaw: init at 22.8.0
Date: Tue, 30 Aug 2022 15:23:59 +0000
Message-ID: <188948.rc958626164@nixpkgs.nixlore.dev>
In-Reply-To: <188948.patch.bb1b2cf2f2a2@nixpkgs.nixlore.dev>
References: <188948@nixpkgs.nixlore.dev> <188948.patch.bb1b2cf2f2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188948#discussion_r958626164
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpaw/default.nix b/pkgs/development/python-modules/gpaw/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +  doCheck = false; # Requires MPI runtime to work in the sandbox
> +  pythonImportsCheckHook = [ "gpaw" ];
> +
> +  passthru = { inherit mpi; };
> +
> +  meta = with lib; {
> +    description = "DFT and beyond within the projector-augmented wave method";

```suggestion
    description = "Density functional theory and beyond within the projector-augmented wave method";
```
Avoid confusion with "discrete Fourier transform"?
