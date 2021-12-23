From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Thu, 23 Dec 2021 19:19:53 +0000
Message-ID: <110762.rc774744565@nixpkgs.nixlore.dev>
In-Reply-To: <110762.patch.8004c4f8b97c@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.patch.8004c4f8b97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r774744565
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thefuck.nix b/nixos/modules/programs/thefuck.nix
> @@ -24,16 +24,17 @@ in
>              The default value is `fuck`, but you can use anything else as well.
>            '';
>          };
> +        recursive = mkEnableOption "recursively applying rules untilthe command runs";

```suggestion
        recursive = mkEnableOption "recursively applying rules until the command runs";
```
