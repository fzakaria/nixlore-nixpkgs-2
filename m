From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren: init at 0.4.0
Date: Fri, 02 Sep 2022 08:47:01 +0000
Message-ID: <189295.rc961445520@nixpkgs.nixlore.dev>
In-Reply-To: <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
References: <189295@nixpkgs.nixlore.dev> <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189295#discussion_r961445520
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/wren/cli.nix b/pkgs/development/compilers/wren/cli.nix
> @@ -0,0 +1,53 @@
> [...]
> +    })
> +  ];
> +
> +  buildInputs = [ python3 ];
> +
> +  buildPhase = ''
> +    make --directory projects/make
> +  '';

```suggestion
  makeFlags = [ "-C projects/make" ];
```
