From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Fri, 13 Aug 2021 12:53:41 +0000
Message-ID: <133763.rc688490566@nixpkgs.nixlore.dev>
In-Reply-To: <133763.patch.774bf82869cc@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.patch.774bf82869cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r688490566
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,17 +2,15 @@
> [...]
>  
>    src = fetchzip {
>      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${version}.tar.xz";
> -    sha256 = "0fy4qsss3i3pkq1rpgjds4aipbwlh1dr9hbbf7jn2a1c63kfks0r";
> +    sha256 = "RUUueSsfEi1H+ckrnPKqbVlWONhCplMMftlyAmwK+ss=";
>    };
>  
> -  patches = [ ./0001-Fix-darwin-build.patch ];



After version update patch is not applicable, conflict
Code in the $src seems similar to result of the patch, but do not understand change in behavior

Is the correct way to check whether modified patch is needed or unpached version ok - is to check whether package builds on darwin?
