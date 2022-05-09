From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Mon, 09 May 2022 21:15:58 +0000
Message-ID: <157129.rc868471871@nixpkgs.nixlore.dev>
In-Reply-To: <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev> <157129.patch.5e3d09b3b0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#discussion_r868471871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,129 @@
> [...]
> +  tags = [ "llvm${llvmMajor}" ];
> +  allowGoReference = true;
>  
> -  prePatch = ''
> -    sed -i s/', "-nostdlibinc"'// builder/builtins.go
> -    sed -i s/'"-nostdlibinc", '// compileopts/config.go builder/picolibc.go
> -  '';
> +  # only strip the compiler

Why not the other things?
