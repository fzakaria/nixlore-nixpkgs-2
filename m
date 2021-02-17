From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 16:33:32 +0000
Message-ID: <101604.rc577761071@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577761071
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -207,6 +207,14 @@ let
> [...]
>        };
>  
> +      enableFscrypt = mkOption {
> +        default = config.security.pam.enableFscrypt;
> +        type = types.bool;
> +          description = ''
> +          Unlocks fscrypt-encrypted filesystems on login via PAM
> +          '';

```suggestion
        description = ''
          Unlocks fscrypt-encrypted filesystems on login via PAM.
        '';
```
