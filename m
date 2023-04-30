From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sun, 30 Apr 2023 10:58:32 +0000
Message-ID: <228956.rc1181209705@nixpkgs.nixlore.dev>
In-Reply-To: <228956.rc1181112629@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev> <228956.rc1181112629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#discussion_r1181209705
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1202,6 +1222,34 @@ in
>        };
>      };
>  
> +    security.pam.zfs = {

a4962a529ed3ba577c80754acc2746b0b8764c81
