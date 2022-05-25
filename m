From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Wed, 25 May 2022 21:10:22 +0000
Message-ID: <170927.rc882118401@nixpkgs.nixlore.dev>
In-Reply-To: <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r882118401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/0.4.nix b/pkgs/development/libraries/libdwarf/0.4.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha512 = "30e5c6c1fc95aa28a014007a45199160e1d9ba870b196d6f98e6dd21a349e9bb31bba1bd6817f8ef9a89303bed0562182a7d46fcbb36aedded76c2f1e0052e1e";
> +  };
> +
> +  configureFlags = [ "--enable-shared" "--disable-nonshared" ];
> +
> +  buildInputs = [ zlib ];
> +
> +  outputs = [ "lib" "bin" "dev" "out" ];

```suggestion
  outputs = [ "bin" "lib" "dev" "out" ];
```
