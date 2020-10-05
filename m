From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Mon, 05 Oct 2020 08:35:11 +0000
Message-ID: <99572.rc499430116@nixpkgs.nixlore.dev>
In-Reply-To: <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev> <99572.patch.81ef443d05db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#discussion_r499430116
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/tilem/default.nix b/pkgs/misc/emulators/tilem/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    buildInputs = [ glib libticables libticonv libtifiles lzma bzip2 ]
> +                  ++ lib.optionals stdenv.isLinux [ acl ]
> +                  ++ lib.optionals stdenv.isDarwin [ darwin.libobjc ];
> +  };
> +  libtifiles = stdenv.mkDerivation {
> +    pname = "libtifiles";
> +    version = "1.1.7";
> +    src = "${tilibs2}/libtifiles2-1.1.7.tar.bz2";

```suggestion
    src = "${tilibs}/libtifiles2-1.1.7.tar.bz2";
```
