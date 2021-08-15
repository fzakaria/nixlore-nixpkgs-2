From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: add global and per-dataset permissions options
Date: Sun, 15 Aug 2021 23:33:39 +0000
Message-ID: <133716.rc689159728@nixpkgs.nixlore.dev>
In-Reply-To: <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
References: <133716@nixpkgs.nixlore.dev> <133716.patch.6802eb424137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133716#discussion_r689159728
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -133,6 +160,30 @@ in
> [...]
> +              Defaults to <option>services.syncoid.localSourceAllow</option> option.
> +            '';
> +          };
> +
> +          localTargetAllow = mkOption {
> +            type = types.listOf types.str;
> +            description = ''
> +              Permissions granted for <option>services.syncoid.user</option> user

```suggestion
              Permissions granted for the <option>services.syncoid.user</option> user
```
