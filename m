From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Avogadro2: init at 1.94.0
Date: Tue, 27 Jul 2021 09:11:50 +0000
Message-ID: <130359.rc677267379@nixpkgs.nixlore.dev>
In-Reply-To: <130359.patch.b5bf1346c0e1@nixpkgs.nixlore.dev>
References: <130359@nixpkgs.nixlore.dev> <130359.patch.b5bf1346c0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130359#discussion_r677267379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/molequeue/default.nix b/pkgs/development/libraries/science/chemistry/molequeue/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace $out/lib/cmake/molequeue/MoleQueueConfig.cmake \
> +      --replace "''${MoleQueue_INSTALL_PREFIX}/$out" "''${MoleQueue_INSTALL_PREFIX}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop integration of high performance computing resources";

homepage is missing?
