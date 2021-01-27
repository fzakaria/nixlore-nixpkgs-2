From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.bootstrap_cmds: update to 121
Date: Wed, 27 Jan 2021 10:44:01 +0000
Message-ID: <109052.rc565205742@nixpkgs.nixlore.dev>
In-Reply-To: <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
References: <109052@nixpkgs.nixlore.dev> <109052.patch.84410e29df37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109052#discussion_r565205742
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/bootstrap_cmds/default.nix
> @@ -3,27 +3,18 @@
>  appleDerivation {
>    nativeBuildInputs = [ yacc flex ];
>  
> -  buildPhase = ''
> +  patchPhase = ''
>      cd migcom.tproj

Recommend using `sourceRoot = "migcom.tproj"`
