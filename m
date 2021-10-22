From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtxclient: fix compilation with olm-3.2.6
Date: Fri, 22 Oct 2021 23:49:35 +0000
Message-ID: <142587.rc734893186@nixpkgs.nixlore.dev>
In-Reply-To: <142587.patch.b964c5da83ec@nixpkgs.nixlore.dev>
References: <142587@nixpkgs.nixlore.dev> <142587.patch.b964c5da83ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142587#discussion_r734893186
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-UKroV1p7jYuNzCAFMsuUsYC/C9AZ1D4rhwpwuER39vc=";
>    };
>  
> +  patches = [ ./fix-compilation-with-olm-3.2.5.patch ];

there should be a comment that tells us when to remove this patch
