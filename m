From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Fri, 14 Jul 2023 19:34:25 +0000
Message-ID: <208841.rc1264084440@nixpkgs.nixlore.dev>
In-Reply-To: <208841.patch.40faf5484639@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.patch.40faf5484639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1264084440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -10,6 +10,16 @@ in {
> [...]
>  
> +    frequency = mkOption {
> +      default = "daily";
> +      type = types.str;
> +      description = lib.mdDoc ''
> +        Frequency at which borgmatic should be run. See
> +        {manpage}`systemd.time(7)` for
> +        options.

```suggestion
        Frequency at which borgmatic should be run.
        See {manpage}`systemd.time(7)` for options.
```
