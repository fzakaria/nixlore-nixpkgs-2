From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: 7.5 -> 7.7
Date: Wed, 27 Sep 2023 22:57:42 +0000
Message-ID: <257119.rc1339310964@nixpkgs.nixlore.dev>
In-Reply-To: <257119.patch.8e2e24377cc7@nixpkgs.nixlore.dev>
References: <257119@nixpkgs.nixlore.dev> <257119.patch.8e2e24377cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257119#discussion_r1339310964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -14,14 +14,14 @@
>  
>  let
>    pname = "pgadmin";
> -  version = "7.5";
> -  yarnSha256 = "sha256-rEKMUZksmR2jPwtXy6drNwAJktK/3Dee6EZVFHPngWs=";
> +  version = "7.7";
> +  yarnSha256 = "sha256-8EbbyZHodrYz4a2IYuIWYGutqvrjauSv34o9KFvR/6c=";

```suggestion
  yarnHash = "sha256-8EbbyZHodrYz4a2IYuIWYGutqvrjauSv34o9KFvR/6c=";
```
nit
