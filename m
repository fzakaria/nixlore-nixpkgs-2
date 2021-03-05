From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] nextcloud: init at 21.0.0
Date: Fri, 05 Mar 2021 04:19:40 +0000
Message-ID: <115142.rc588022951@nixpkgs.nixlore.dev>
In-Reply-To: <115142.patch.da0234e2c602@nixpkgs.nixlore.dev>
References: <115142@nixpkgs.nixlore.dev> <115142.patch.da0234e2c602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115142#discussion_r588022951
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -362,9 +386,10 @@ in {
>            support upgrades that skip multiple versions (i.e. an upgrade from 17 to 19 isn't
>            possible, but an upgrade from 18 to 19).
>          '')
> -        ++ (optional (versionOlder cfg.package.version "20") ''
> +        ++ (optional (versionOlder cfg.package.version "21") ''
>            The latest Nextcloud release is v20 which can be installed by setting

```suggestion
          The latest Nextcloud release is v21 which can be installed by setting
```
