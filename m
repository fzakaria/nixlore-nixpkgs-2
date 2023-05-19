From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 17:41:08 +0000
Message-ID: <232012.rc1199216938@nixpkgs.nixlore.dev>
In-Reply-To: <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199216938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +printf "${YELLOW}Will now convert the v2 lockfile. This will download the npm packages to get the metadata.\n"
> +printf "Please note: This will take some time!${NC}\n"
> +yarn-lock-converter -i yarn.lock -o yarn_v1.lock --cache .cache
> +printf "${GREEN}Conversion done${NC}\n"
> +
> +###########################################################################
> +# Do some post-convert corrections (namely add '"' to multipackage lines) #
> +###########################################################################

```suggestion
# Do some post-convert corrections (namely add '"' to multipackage lines)
```
same here, I don't think the comments add to much value and we could remove them to shorten the entire script
