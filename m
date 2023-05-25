From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus-sasl-xoauth2: init at 0.2
Date: Thu, 25 May 2023 19:16:56 +0000
Message-ID: <199985.rc1205917516@nixpkgs.nixlore.dev>
In-Reply-To: <199985.patch.c8faadaf0b75@nixpkgs.nixlore.dev>
References: <199985@nixpkgs.nixlore.dev> <199985.patch.c8faadaf0b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199985#discussion_r1205917516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix b/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-lI8uKtVxrziQ8q/Ss+QTgg1xTObZUTAzjL3MYmtwyd8=";
> +  };
> +
> +  nativeBuildInputs = [ autoconf libtool automake ];
> +
> +  buildInputs = [ cyrus_sasl ];
> +
> +  preConfigure = "./autogen.sh";

```suggestion
  preConfigure = ''
    ./autogen.sh
  '';
```
