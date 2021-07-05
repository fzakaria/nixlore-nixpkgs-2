From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:12:17 +0000
Message-ID: <128986.rc664141089@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # from Dockerfile
> +  CPPFLAGS="-DPNG_ARM_NEON_OPT=0";
> +
> +  format = "other";
> +
> +  postPatch = ''
> +    # sed -r 's|LC_ALL=en_US.UTF-8.* Makefile.sphinx .*$|true|g' -i Makefile
> +    patchShebangs .

Please specify the files/directories that need patching?
