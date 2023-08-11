From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: added aarch64-linux support
Date: Fri, 11 Aug 2023 11:56:43 +0000
Message-ID: <247769.rc1291253827@nixpkgs.nixlore.dev>
In-Reply-To: <247769.rc1286182477@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev> <247769.rc1286182477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769#discussion_r1291253827
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -143,7 +146,7 @@ let
>        '';
>        homepage = "ONLYOFFICE Document Server is an online office suite comprising viewers and editors";
>        license = licenses.agpl3;
> -      platforms = [ "x86_64-linux" ];
> +      platforms = [ "aarch64-linux" "x86_64-linux" ];

@SuperSandro2000 updated as requested.
