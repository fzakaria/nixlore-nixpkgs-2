From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Sat, 30 Oct 2021 22:39:45 +0000
Message-ID: <143834.rc739723620@nixpkgs.nixlore.dev>
In-Reply-To: <143834.rc739690927@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev> <143834.rc739690927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#discussion_r739723620
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -12,19 +33,23 @@
>  }:
>  
>  let
> -
> +  boolToString = b: if b then "true" else "false";

Thanks, was looking at the wrong library module so I did not find this.
