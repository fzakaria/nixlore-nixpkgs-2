From: "thomasdesr" <thomasdesr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutagen-compose: 0.16.5 -> 0.17.0
Date: Wed, 08 Mar 2023 22:20:19 +0000
Message-ID: <219554.rc1130130070@nixpkgs.nixlore.dev>
In-Reply-To: <219554.rc1130108767@nixpkgs.nixlore.dev>
References: <219554@nixpkgs.nixlore.dev> <219554.rc1130108767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219554#discussion_r1130130070
X-GitHub-Login: thomasdesr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mutagen-compose/default.nix b/pkgs/tools/misc/mutagen-compose/default.nix
> @@ -1,28 +1,37 @@
> [...]
> -  vendorHash = "sha256-EkLeB2zUJkKCWsJxMiYHSDgr0/8X24MT0Jp0nuYebds=";
> +  vendorHash = "sha256-A4nLRzgkg8xbODlKyNRg04Qpwd8tUyG44M7zYw1p96U=";
>  
>    doCheck = false;
>  
>    subPackages = [ "cmd/mutagen-compose" ];
>  
> +  tags = [ "mutagencompose" ] ++ lib.optional withSSPL "mutagensspl";

Oh I can't read, I read this as for `mutagen` itself. Please ignore!
