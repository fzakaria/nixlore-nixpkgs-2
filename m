From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.jdk-bin: init at 1751.21
Date: Mon, 03 Jan 2022 07:08:03 +0000
Message-ID: <152723.rc777316907@nixpkgs.nixlore.dev>
In-Reply-To: <152723.patch.b701063283e5@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev> <152723.patch.b701063283e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723#discussion_r777316907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    cd ..;
> +    mv $sourceRoot/jbrsdk $out;
> +  '';
> +
> +  postFixup = ''
> +  '';
> +

```suggestion
```
