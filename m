From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sat, 25 Jun 2022 22:23:03 +0000
Message-ID: <120571.rc906729899@nixpkgs.nixlore.dev>
In-Reply-To: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r906729899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -510,7 +511,7 @@ in {
>              description = ''
>                Shell commands to run just before exit. They are executed
>                even if a previous command exits with a non-zero exit code.
> -              The latter is available as <literal>$exitStatus</literal>.
> +              The latter is available as <literal>$EXIT_CODE</literal>.
>              '';
>              default = "";

```suggestion
            default = null;
```
