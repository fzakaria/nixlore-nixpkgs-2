From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.10.0 -> 0.10.1
Date: Sat, 26 Dec 2020 21:51:16 +0000
Message-ID: <107644.rc549035001@nixpkgs.nixlore.dev>
In-Reply-To: <107644.patch.58899f1454bf@nixpkgs.nixlore.dev>
References: <107644@nixpkgs.nixlore.dev> <107644.patch.58899f1454bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107644#discussion_r549035001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libstrophe/default.nix b/pkgs/development/libraries/libstrophe/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "strophe";
>      repo = pname;
>      rev = version;
> -    sha256 = "1hizw695fw0cy88h1dpl9pvniapml2zw9yvxck8xvxbqfz54jwja";
> +    sha256 = "11d341avsfr0z4lq15cy5dkmff6qpy91wkgzdpfdy31l27pa1g79";
>    };
>  
>    nativeBuildInputs = [ automake autoconf pkgconfig libtool check ];

```suggestion
  nativeBuildInputs = [ automake autoconf pkg-config libtool check ];
```
