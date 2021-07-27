From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Tue, 27 Jul 2021 09:17:17 +0000
Message-ID: <130359.rc677271399@nixpkgs.nixlore.dev>
In-Reply-To: <130359.patch.43e749aa76d2@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.patch.43e749aa76d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r677271399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace $out/lib/cmake/${pname}/AvogadroLibsConfig.cmake \
> +      --replace "''${AvogadroLibs_INSTALL_PREFIX}/$out" "''${AvogadroLibs_INSTALL_PREFIX}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Molecule editor and visualizer";

Missing homepage.
