From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.10.0 -> 0.10.1
Date: Sun, 27 Dec 2020 13:26:03 +0000
Message-ID: <107644.rc549113252@nixpkgs.nixlore.dev>
In-Reply-To: <107644.rc549111398@nixpkgs.nixlore.dev>
References: <107644@nixpkgs.nixlore.dev> <107644.rc549111398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107644#discussion_r549113252
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libstrophe/default.nix b/pkgs/development/libraries/libstrophe/default.nix
> @@ -1,35 +1,33 @@
> [...]
> -    sha256 = "1hizw695fw0cy88h1dpl9pvniapml2zw9yvxck8xvxbqfz54jwja";
> +    sha256 = "11d341avsfr0z4lq15cy5dkmff6qpy91wkgzdpfdy31l27pa1g79";
>    };
>  
> -  nativeBuildInputs = [ automake autoconf pkgconfig libtool check ];
> -  buildInputs = [ openssl expat ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ openssl expat libtool check ];

No, you are correct. `libmesode` is a fork of `libstrophe`, but I've not had the chance to sync them up until now. However, as with `libmesode` I cannot investigate the darwin issues.
