From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Sun, 26 Feb 2023 20:43:43 +0000
Message-ID: <208363.rc1118149253@nixpkgs.nixlore.dev>
In-Reply-To: <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.patch.c7695805ca3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1118149253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -83,9 +94,14 @@ in
>          config.users.defaultUserShell;
>  
>      environment.etc =
> -      { # /etc/login.defs: global configuration for pwdutils.  You
> +      {
> +        # /etc/login.defs: global configuration for pwdutils.  You
>          # cannot login without it!

```suggestion
        # /etc/login.defs: global configuration for pwdutils.
        # You cannot login without it!
```
