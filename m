From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: fix backticks in Markdown descriptions
Date: Sat, 21 Jan 2023 16:11:05 +0000
Message-ID: <211911.rc1083306188@nixpkgs.nixlore.dev>
In-Reply-To: <211911.patch.bd1640346ded@nixpkgs.nixlore.dev>
References: <211911@nixpkgs.nixlore.dev> <211911.patch.bd1640346ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211911#discussion_r1083306188
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -181,7 +181,7 @@ in
>                  example = "pid";
>                  description = lib.mdDoc ''
>                    The name of the column in the log table to which the pid of the
> -                  process utilising the `pam_mysql's` authentication
> +                  process utilising the `pam_mysql` authentication

```suggestion
                  process utilising the `pam_mysql`'s authentication
```
