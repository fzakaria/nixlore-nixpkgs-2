From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Fri, 21 Jul 2023 21:38:43 +0000
Message-ID: <219825.rc1271127831@nixpkgs.nixlore.dev>
In-Reply-To: <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1271127831
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -15,15 +15,20 @@ let
>  in
>  buildGoModule rec {
>    pname = "kube3d";
> -  version = "5.4.4";
> +  version = "5.4.8";

5.5.1 is out
