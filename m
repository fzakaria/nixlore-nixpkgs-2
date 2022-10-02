From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 02 Oct 2022 08:32:23 +0000
Message-ID: <193757.rc985201512@nixpkgs.nixlore.dev>
In-Reply-To: <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r985201512
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -331,7 +331,7 @@ in
>      # Block SSH if there are too many failing connection attempts.
>      # Benefits from verbose sshd logging to observe failed login attempts,
>      # so we set that here unless the user overrode it.
> -    services.openssh.logLevel = lib.mkDefault "VERBOSE";
> +    services.openssh.settings.logLevel = lib.mkDefault "VERBOSE";

```suggestion
    services.openssh.settings.LogLevel = lib.mkDefault "VERBOSE";
```
