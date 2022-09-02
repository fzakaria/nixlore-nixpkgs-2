From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren: init at 0.4.0
Date: Fri, 02 Sep 2022 08:47:56 +0000
Message-ID: <189295.rc961446274@nixpkgs.nixlore.dev>
In-Reply-To: <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
References: <189295@nixpkgs.nixlore.dev> <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189295#discussion_r961446274
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/wren/cli.nix b/pkgs/development/compilers/wren/cli.nix
> @@ -0,0 +1,53 @@
> [...]
> +    echo "======== Testing Wren CLI ========"
> +
> +    python3 util/test.py
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv bin/wren_cli $out/bin/wren

```suggestion
    install -Dm755 bin/wren_cli $out/bin/wren
```
