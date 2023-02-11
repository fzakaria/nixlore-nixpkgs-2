From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Sat, 11 Feb 2023 10:08:19 +0000
Message-ID: <214481.rc1103586907@nixpkgs.nixlore.dev>
In-Reply-To: <214481.patch.206da520053c@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev> <214481.patch.206da520053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#discussion_r1103586907
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/squawk/default.nix b/pkgs/development/tools/squawk/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ]);
> +
> +  LIBPG_QUERY_PATH = libpg_query13;
> +
> +  meta = with lib; {
> +    description = "Linter for PostgreSQL, focused on migrations";
> +    homepage = "https://squawkhq.com/";
> +    changelog = "https://github.com/sbdchd/squawk/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/sbdchd/squawk/blob/v${version}/CHANGELOG.md";
```
