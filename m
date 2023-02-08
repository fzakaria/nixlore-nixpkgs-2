From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meep: init at 1.25.0
Date: Wed, 08 Feb 2023 09:34:50 +0000
Message-ID: <214924.rc1099876971@nixpkgs.nixlore.dev>
In-Reply-To: <214924.rc1097535763@nixpkgs.nixlore.dev>
References: <214924@nixpkgs.nixlore.dev> <214924.rc1097535763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214924#discussion_r1099876971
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

Ok, can you please add the link to the tutorial and a short comment about the purpose of the test.
