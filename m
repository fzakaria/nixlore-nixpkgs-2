From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Wed, 17 Feb 2021 08:21:21 +0000
Message-ID: <112989.rc577407814@nixpkgs.nixlore.dev>
In-Reply-To: <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev> <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#discussion_r577407814
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -20,6 +20,7 @@
>  , javacSupport ? false, javacPackages ? [ openjdk8 ]
>  , odbcSupport ? false, odbcPackages ? [ unixODBC ]
>  , withSystemd ? stdenv.isLinux # systemd support in epmd
> +, opensslPackage ? openssl

Somehow it feels weird still that this is called `opensslPackage` instead of just `openssl`.
