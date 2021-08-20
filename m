From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Fri, 20 Aug 2021 19:38:25 +0000
Message-ID: <134965.rc693178305@nixpkgs.nixlore.dev>
In-Reply-To: <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.patch.d4e53dacfa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r693178305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pkg-config
> +    ragel
> +  ];
> +
> +  propagatedBuildInputs = [ arpa2cm lmdb libkrb5 libressl ];
> +
> +  # otherwise the tests fail
> +  preConfigure = "mkdir -p build";

```suggestion
  preConfigure = ''
    mkdir -p build
  '';
```
