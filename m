From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm-lock-export: init at 0.4.0
Date: Wed, 05 Apr 2023 23:09:08 +0000
Message-ID: <224216.rc1159111430@nixpkgs.nixlore.dev>
In-Reply-To: <224216.patch.ffcfd3faa5a9@nixpkgs.nixlore.dev>
References: <224216@nixpkgs.nixlore.dev> <224216.patch.ffcfd3faa5a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224216#discussion_r1159111430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pnpm-lock-export/default.nix b/pkgs/development/web/pnpm-lock-export/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = with lib; {
> +    description = "A utility for converting pnpm-lock.yaml to other lockfile formats";
> +    homepage = "https://github.com/cvent/pnpm-lock-export";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
this defaults to nodejs.meta.platforms
