From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 15:25:27 +0000
Message-ID: <144253.rc747594517@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r747594517
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  checkInputs = [ fields ];
> +
> +  pythonImportsCheck = [ "polarizationsolver" ];
> +
> +  meta = with lib; {
> +    description = "Multipole moment solver for quantum chemistry and polarisable embedding";
> +    homepage = "https://gitlab.com/reinholdt/polarizationsolver";
> +    license = licenses.gpl3Only;

I read this as ``gpl3Plus``: https://gitlab.com/reinholdt/polarizationsolver/-/blob/master/LICENSE#L637-640
