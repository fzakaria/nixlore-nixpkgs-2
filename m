From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:29:08 +0000
Message-ID: <144253.rc745794423@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.a6a5114653c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745794423
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pythonImportsCheck = [ "polarizationsolver" ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Multipole moment solver for quantum chemistry and polarisable embedding";
> +    homepage = "https://gitlab.com/reinholdt/polarizationsolver";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;

linux only?
