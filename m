From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: init at 12.0.1
Date: Mon, 21 Dec 2020 18:42:17 +0000
Message-ID: <107273.rc546867873@nixpkgs.nixlore.dev>
In-Reply-To: <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
References: <107273@nixpkgs.nixlore.dev> <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107273#discussion_r546867873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xed/default.nix b/pkgs/development/libraries/xed/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "07zfff8zf29c2n0wal87hiqfq3cwcjn80zz78mz0nyjfj09nd39f";
> +  };
> +
> +  nativeBuildInputs = [ mbuild ];
> +
> +  # this will build, test and install
> +  buildPhase = ''
> +    ./mfile.py test --prefix $out

```suggestion
  buildPhase = ''
    # this will build, test and install
    ./mfile.py test --prefix $out
```
