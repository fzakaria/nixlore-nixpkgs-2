From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 18:20:27 +0000
Message-ID: <232012.rc1199249623@nixpkgs.nixlore.dev>
In-Reply-To: <232012.rc1199218526@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.rc1199218526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199249623
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +printf "${GREEN}Done${NC}\n"
> +
> +##########################################
> +# add the v1 `yarn.lock` file to nixpkgs #
> +##########################################
> +
> +printf "${YELLOW}Copy files to nixpkgs${NC}\n"
> +cp yarn.lock "$nixpkgs/pkgs/tools/admin/pgadmin/"

why move? It gets deleted anyway later on
