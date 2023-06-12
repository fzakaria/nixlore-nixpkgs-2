From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 12 Jun 2023 11:07:31 +0000
Message-ID: <217229.rc1226485423@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1226485423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +      # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
> +      tar --owner=0 --group=0 --numeric-owner --format=gnu \
> +          --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
> +          -czf $out -C ${depsDir} .
> +    '';
> +
> +    outputHash = "sha256-bx6oLKO9KmoHqteWacGfe+CEgDVJG5Yndepov/mnSCc=";
> +    outputHashAlgo = "sha256";

```suggestion
```
Redundant with Sri hashes
