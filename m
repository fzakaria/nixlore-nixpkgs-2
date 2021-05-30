From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: init at unstable-2021-05-10
Date: Sun, 30 May 2021 03:24:14 +0000
Message-ID: <124878.rc642012107@nixpkgs.nixlore.dev>
In-Reply-To: <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
References: <124878@nixpkgs.nixlore.dev> <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124878#discussion_r642012107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bsp-layout/default.nix b/pkgs/tools/misc/bsp-layout/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    substituteInPlace $out/bin/bsp-layout --replace 'bc ' '${bc}/bin/bc '
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manage layouts in bspwm";
> +    homepage = "https://github.com/phenax/bsp-layout";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ devins2518 ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add devins2518``.
