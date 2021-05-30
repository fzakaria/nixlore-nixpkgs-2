From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: init at unstable-2021-05-10
Date: Sun, 30 May 2021 18:50:41 +0000
Message-ID: <124878.rc642113910@nixpkgs.nixlore.dev>
In-Reply-To: <124878.rc642012107@nixpkgs.nixlore.dev>
References: <124878@nixpkgs.nixlore.dev> <124878.rc642012107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124878#discussion_r642113910
X-GitHub-Login: devins2518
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

Added in 0db78d6.
