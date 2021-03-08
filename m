From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Mon, 08 Mar 2021 11:47:27 +0000
Message-ID: <114449.rc589363799@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.fcd5b991a0bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589363799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ORIG_GERBIL_HOME="\$GERBIL_HOME"
> +    unset GERBIL_HOME
> +    GERBIL_LOADPATH="${gerbil-support.gerbilLoadPath (["$out"] ++ gerbilInputs)}"
> +    GLOW_SOURCE="\''${GLOW_SOURCE:-$out/share/glow}"
> +    GERBIL_PATH="\$HOME/.cache/glow/gerbil"
> +    export GERBIL_PATH GERBIL_LOADPATH GLOW_SOURCE ORIG_GERBIL_PATH ORIG_GERBIL_LOADPATH ORIG_GERBIL_HOME
> +    exec ${gerbil}/bin/gxi $out/gerbil/lib/mukn/glow/main.ss "\$@"
> +    END

```suggestion
    EOF
```
