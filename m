From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu_scripts: init at unstable-2023-03-16
Date: Mon, 03 Apr 2023 10:57:36 +0000
Message-ID: <221649.rc1155806304@nixpkgs.nixlore.dev>
In-Reply-To: <221649.patch.2707d0e3c827@nixpkgs.nixlore.dev>
References: <221649@nixpkgs.nixlore.dev> <221649.patch.2707d0e3c827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221649#discussion_r1155806304
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/nu_scripts/default.nix b/pkgs/shells/nushell/nu_scripts/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +  
> +    mkdir -p $out/share/nu_scripts
> +    mv ./* $out/share/nu_scripts
> +

```suggestion
 
    mkdir -p $out/share/nu_scripts
    mv ./* $out/share/nu_scripts
 
```
