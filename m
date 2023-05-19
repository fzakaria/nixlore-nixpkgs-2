From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgadmin4: 7.0 -> 7.1
Date: Fri, 19 May 2023 17:38:47 +0000
Message-ID: <232012.rc1199214917@nixpkgs.nixlore.dev>
In-Reply-To: <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
References: <232012@nixpkgs.nixlore.dev> <232012.patch.c3c2b4769e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232012#discussion_r1199214917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -0,0 +1,130 @@
> [...]
> +#             `yarn.lock` file back to version 1.              #
> +#   This isn't trivially done and relies on 3rd party tools    #
> +#       and a hand-written converter (in this script).         #
> +# Also, the converter cannot check for `github` repos in the   #
> +#   `yarn.lock` file, which this script will add automatically #
> +################################################################
> +
> +

```suggestion
# This script will update pgadmin4 in nixpkgs.
# Due to recent changes upstream, we will need to convert the `yarn.lock` file back to version 1.
# This isn't trivially done and relies on 3rd party tools and a hand-written converter (in this script).
# Also, the converter cannot check for `github` repos in the `yarn.lock` file, which this script will add automatically
```
