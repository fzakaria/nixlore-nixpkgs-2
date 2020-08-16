From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:23:07 +0000
Message-ID: <95514.rc471055253@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.b39659fa5802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/5.6.x.nix b/pkgs/servers/sql/mysql/5.6.x.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  passthru.mysql_initialize_datadir_cmd = {mysql, user, dataDir, ...}: ''
> +    ${mysql}/bin/mysql_install_db "--user=${user} --datadir=${dataDir} --basedir=${mysql} ";
> +  '';
> +
> +  meta = {
> +    homepage = http://www.mysql.com/;
> +    description = "The world's most popular open source database"; };

please add license and maintainer
