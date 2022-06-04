From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: drop
Date: Sat, 04 Jun 2022 15:31:40 +0000
Message-ID: <176224.rc889573709@nixpkgs.nixlore.dev>
In-Reply-To: <176224.patch.2a97f41dd0ed@nixpkgs.nixlore.dev>
References: <176224@nixpkgs.nixlore.dev> <176224.patch.2a97f41dd0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176224#discussion_r889573709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -826,6 +826,7 @@ mapAliases ({
>    manpages = throw "'manpages' has been renamed to/replaced by 'man-pages'"; # Converted to throw 2022-02-22
>    marathon = throw "marathon has been removed from nixpkgs, as it's unmaintained"; # Added 2020-08-15
>    mariadb-client = hiPrio mariadb.client; #added 2019.07.28
> +  marp = throw "marp has been removed from nixpkgs, as it's unmaintained"; # Added 2022-06-04

```suggestion
  marp = throw "marp has been removed from nixpkgs, as it's unmaintained and has security issues."; # Added 2022-06-04
```
