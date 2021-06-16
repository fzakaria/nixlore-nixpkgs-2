From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.4.5 -> 7.5.2
Date: Wed, 16 Jun 2021 16:30:41 +0000
Message-ID: <126996.rc652856191@nixpkgs.nixlore.dev>
In-Reply-To: <126996.patch.3979f8df9e9b@nixpkgs.nixlore.dev>
References: <126996@nixpkgs.nixlore.dev> <126996.patch.3979f8df9e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126996#discussion_r652856191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpqxx/default.nix b/pkgs/development/libraries/libpqxx/default.nix
> @@ -1,24 +1,24 @@
> [...]
> +  buildInputs = [ postgresql ];
>  
>    preConfigure = ''
>      patchShebangs .
>    '';
>  
> -  configureFlags = [ "--enable-shared" ];
> +  configureFlags = [ "--enable-shared --disable-documentation" ];

What kind of doc is this? I think we should build it.
