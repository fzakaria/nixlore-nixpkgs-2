From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Mon, 08 Mar 2021 11:47:22 +0000
Message-ID: <114449.rc589363740@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589363740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "1a2w7fqmh7xf641dg60kg5yccii743jb2fyy0p3avjkn4vgkyd9r";
> +    };
> +
> +  postInstall = ''
> +    mkdir -p $out/bin $out/gerbil/lib/mukn/glow $out/share/glow/dapps
> +    cp main.ss $out/gerbil/lib/mukn/glow/
> +    cp dapps/{buy_sig,coin_flip,rps_simple}.glow $out/share/glow/dapps
> +    cat > $out/bin/glow <<END

```suggestion
    cat > $out/bin/glow <<EOF
```
