From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: init at 2.0.0b13
Date: Tue, 17 May 2022 23:18:56 +0000
Message-ID: <173134.rc875345179@nixpkgs.nixlore.dev>
In-Reply-To: <173134.patch.845591e71bfd@nixpkgs.nixlore.dev>
References: <173134@nixpkgs.nixlore.dev> <173134.patch.845591e71bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173134#discussion_r875345179
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30940,6 +30942,8 @@ with pkgs;
>  
>    ytmdl = callPackage ../tools/misc/ytmdl { };
>  
> +  yutto = callPackage ../tools/misc/yutto { };

Couldn't we use `toPythonApplication` here as well?
