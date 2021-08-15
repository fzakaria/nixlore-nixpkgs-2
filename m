From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Sun, 15 Aug 2021 23:33:59 +0000
Message-ID: <133716.rc689159754@nixpkgs.nixlore.dev>
In-Reply-To: <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r689159754
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -133,6 +160,30 @@ in
> [...]
> +            type = types.listOf types.str;
> +            description = ''
> +              Permissions granted for <option>services.syncoid.user</option> user
> +              for local target datasets. See
> +              <link xlink:href="https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html"/>
> +              for available permissions.
> +              Make sure to include <literal>change-key</literal> permission if you send raw encrypted datasets,
> +              <literal>compression</literal> permission if you send raw compressed datasets, and so on.

```suggestion
              Make sure to include the <literal>change-key</literal> permission if you send raw encrypted datasets,
              the <literal>compression</literal> permission if you send raw compressed datasets, and so on.
```
