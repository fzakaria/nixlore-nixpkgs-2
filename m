From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: init at 0.13.0
Date: Mon, 05 Jul 2021 16:55:25 +0000
Message-ID: <128103.rc664052048@nixpkgs.nixlore.dev>
In-Reply-To: <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
References: <128103@nixpkgs.nixlore.dev> <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128103#discussion_r664052048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "Odin";
> +    rev = "v${version}";
> +    sha256 = "ke2HPxVtF/Lh74Tv6XbpM9iLBuXLdH1+IE78MAacfYY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];

```suggestion
  ];
  
  buildInputs = lib.optional stdenv.isDarwin iconv;
```
