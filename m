From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnat-wrapper/cc-wrapper cleanup and fixes
Date: Fri, 17 Feb 2023 21:09:17 +0000
Message-ID: <99027.rc1110366233@nixpkgs.nixlore.dev>
In-Reply-To: <99027.patch.fd60deab99ed@nixpkgs.nixlore.dev>
References: <99027@nixpkgs.nixlore.dev> <99027.patch.fd60deab99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99027#discussion_r1110366233
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/role.bash b/pkgs/build-support/setup-hooks/role.bash
> @@ -17,7 +17,7 @@ function getRole() {
>              role_post='_FOR_TARGET'
>              ;;
>          *)
> -            echo "@name@: used as improper sort of dependency" >2
> +            echo "@name@: used as improper sort of dependency" >&2

both changes to this file were fixed in https://github.com/nixos/nixpkgs/commit/8ed1104a4a0c7f6cc289dd35b5dfd46539dcd8be
