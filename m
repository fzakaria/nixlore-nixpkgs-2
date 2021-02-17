From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Wed, 17 Feb 2021 16:44:26 +0000
Message-ID: <101604.rc577769965@nixpkgs.nixlore.dev>
In-Reply-To: <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.patch.36a3b9d6b131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r577769965
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -622,6 +637,8 @@ in
>  
>      security.pam.enableOTPW = mkEnableOption "the OTPW (one-time password) PAM module";
>  
> +    security.pam.enableFscrypt = mkEnableOption "fscrypt filesystem encryption PAM module";

```suggestion
    security.pam.enableFscrypt = mkEnableOption "the fscrypt filesystem encryption PAM module";
```
