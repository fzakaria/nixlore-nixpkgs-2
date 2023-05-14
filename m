From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: 2022-10-13 -> 2023-05-13
Date: Sun, 14 May 2023 17:05:15 +0000
Message-ID: <231752.rc1193179734@nixpkgs.nixlore.dev>
In-Reply-To: <231752.patch.2d324cb70d28@nixpkgs.nixlore.dev>
References: <231752@nixpkgs.nixlore.dev> <231752.patch.2d324cb70d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231752#discussion_r1193179734
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/update.sh b/pkgs/applications/audio/psst/update.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +if [ -z "$rev" ]; then
> +    rev="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/jpochyla/psst/commits?per_page=1" | jq -r '.[0].sha')"
> +fi
> +
> +version="unstable-$(date +%F)"
> +
> +# Woodpecker repository

```suggestion
# Sources
```
