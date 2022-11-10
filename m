From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: support fscrypt login protectors
Date: Thu, 10 Nov 2022 17:14:22 +0000
Message-ID: <199587.rc1019412012@nixpkgs.nixlore.dev>
In-Reply-To: <199587.rc1019336276@nixpkgs.nixlore.dev>
References: <199587@nixpkgs.nixlore.dev> <199587.rc1019336276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199587#discussion_r1019412012
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1169,7 +1185,7 @@ in
>        ++ optionals config.security.pam.krb5.enable [pam_krb5 pam_ccreds]
>        ++ optionals config.security.pam.enableOTPW [ pkgs.otpw ]
>        ++ optionals config.security.pam.oath.enable [ pkgs.oath-toolkit ]
> -      ++ optionals config.security.pam.p11.enable [ pkgs.pam_p11 ]

Probably got lost in a manual rebase. I'll restore it.
