From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flopoco: init at 4.1.3
Date: Fri, 25 Nov 2022 16:48:52 +0000
Message-ID: <200459.rc1032600958@nixpkgs.nixlore.dev>
In-Reply-To: <200459.patch.61c1033a188a@nixpkgs.nixlore.dev>
References: <200459@nixpkgs.nixlore.dev> <200459.patch.61c1033a188a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200459#discussion_r1032600958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flopoco/default.nix b/pkgs/applications/science/electronics/flopoco/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    installShellFiles
> +  ];
> +
> +  buildInputs = [
> +    bison

bison is nativeBuildInputs, too. Please set strictDeps = true to better enforce splicing.
