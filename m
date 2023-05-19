From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 17:40:45 +0000
Message-ID: <232012.rc1199216471@nixpkgs.nixlore.dev>
In-Reply-To: <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199216471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +cd "pgadmin4-$newest_version/web"
> +
> +
> +######################################
> +# Convert the `yarn.lock` file to v1 #
> +######################################
> +
> +printf "${YELLOW}Will now convert the v2 lockfile. This will download the npm packages to get the metadata.\n"

We don't really need comments on what is happening. Removing them keeps the script shorter and to the point.
