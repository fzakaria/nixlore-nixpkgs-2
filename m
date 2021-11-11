From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] percona: add some tools and new versions
Date: Thu, 11 Nov 2021 14:10:31 +0000
Message-ID: <144578.rc747530668@nixpkgs.nixlore.dev>
In-Reply-To: <144578.patch.584251d8fe42@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev> <144578.patch.584251d8fe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578#discussion_r747530668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/innotop/default.nix b/pkgs/tools/admin/innotop/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = with perlPackages; [ DBI DBDmysql TermReadKey ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/innotop/innotop";
> +    description = "'top' clone for MySQL with many features and flexibility";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ ];

Please add yourself to maintainers.
