From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 06:14:24 +0000
Message-ID: <153098.rc1102313268@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc876497331@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc876497331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r1102313268
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -28,6 +29,28 @@ in
>          '';
>        };
>  
> +      mountAtMedia = mkOption {

 It can't be done. `udisks2` only allows for `/media` or `/run/media/user`.
