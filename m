From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsclient: init at 1.5, pam_dp9ik: init at 1.5
Date: Tue, 04 Jul 2023 20:24:53 +0000
Message-ID: <240960.rc1252339127@nixpkgs.nixlore.dev>
In-Reply-To: <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
References: <240960@nixpkgs.nixlore.dev> <240960.patch.5f97e78c64c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240960#discussion_r1252339127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -913,6 +916,34 @@ in
>  
>      security.pam.enableOTPW = mkEnableOption (lib.mdDoc "the OTPW (one-time password) PAM module");
>  
> +    security.pam.dp9ik = {
> +      enable = mkOption {

Please use mkEnable option
