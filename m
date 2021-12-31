From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:26:22 +0000
Message-ID: <152982.rc777042629@nixpkgs.nixlore.dev>
In-Reply-To: <152982.rc777041917@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev> <152982.rc777041917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#discussion_r777042629
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5927,6 +5927,8 @@ with pkgs;
>  
>    gnuapl = callPackage ../development/interpreters/gnu-apl { };
>  
> +  gnu_shepherd = callPackage ../misc/gnu_shepherd { };

I recommend `gnu-shepard`.

```
nix-repl> gnu
gnu-cobol            gnucap               gnugrep              gnumeric             gnupg1compat         gnuradio             gnuradioMinimal      gnutls
gnu-config           gnucash              gnujump              gnunet               gnupg1orig           gnuradio3_7          gnuradioPackages     gnutls-kdh
gnu-efi              gnuchess             gnuk                 gnunet-gtk           gnupg22              gnuradio3_7Minimal   gnused
gnu-pw-mgr           gnuclad              gnulib               gnupatch             gnuplot              gnuradio3_7Packages  gnused_422
gnu-smalltalk        gnudatalanguage      gnum4                gnupg                gnuplot_aquaterm     gnuradio3_8          gnushogi
gnuapl               gnufdisk             gnumake              gnupg-pkcs11-scd     gnuplot_qt           gnuradio3_8Minimal   gnustep
gnubg                gnugo                gnumake42            gnupg1               gnupth               gnuradio3_8Packages  gnutar
```
