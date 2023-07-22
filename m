From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sat, 22 Jul 2023 22:16:30 +0000
Message-ID: <238378.rc1271354112@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1271354112
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hfst/default.nix b/pkgs/development/libraries/hfst/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    swig
> +  ];
> +  buildInputs = [
> +    gettext
> +    icu
> +  ];
> +
> +  configureFlags = [ "--enable-all-tools" ];

```suggestion
  buildInputs = [
    foma
    gettext
    icu
    zlib
  ];

  configureFlags = [
    "--enable-all-tools"
    "--with-foma-upstream=true"
  ];
```
