From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/borgbackup: Add a persistentTimer option.
Date: Mon, 17 Jan 2022 11:20:14 +0000
Message-ID: <153346.rc785876653@nixpkgs.nixlore.dev>
In-Reply-To: <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
References: <153346@nixpkgs.nixlore.dev> <153346.patch.7caa6f4de48a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153346#discussion_r785876653
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -320,6 +330,19 @@ in {
>              '';
>            };
>  
> +          persistentTimer = mkOption {
> +            default = false;
> +            type = types.bool;
> +            example = true;
> +            description = ''

```suggestion
            description = literalDocBook ''
```
