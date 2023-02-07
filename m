From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Tue, 07 Feb 2023 09:54:49 +0000
Message-ID: <214924.rc1098432024@nixpkgs.nixlore.dev>
In-Reply-To: <214924.rc1097535763@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.rc1097535763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1098432024
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "--with-openmp"
> +    "--enable-maintainer-mode"
> +  ];
> +
> +  passthru = { inherit mpi; };
> +
> +  doCheck = true;
> +  checkPhase = ''

Is there any way we can simplify the part between`import` and `sim.run`?
