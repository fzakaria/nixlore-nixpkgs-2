From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 27 Mar 2022 09:55:18 +0000
Message-ID: <164982.rc835881593@nixpkgs.nixlore.dev>
In-Reply-To: <164982.r922428864@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.r922428864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r835881593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan2/default.nix b/pkgs/development/compilers/alan2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    bin=$out/bin
> +    share=$out/share/alan2
> +    mkdir -p $bin $share
> +    cp compiler/alan $bin/alan2
> +    cp interpreter/arun $bin/arun2
> +    cp alan.readme ChangeLog $share

```suggestion
    mkdir -p $out/bin $out/share/alan2
    cp compiler/alan $out/bin/alan2
    cp interpreter/arun $out/bin/arun2
    cp alan.readme ChangeLog $out/share/alan2
```
