From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: no longer broken on aarch64
Date: Sat, 06 Mar 2021 18:21:50 +0000
Message-ID: <115248.rc588913616@nixpkgs.nixlore.dev>
In-Reply-To: <115248.patch.5e00a59aa708@nixpkgs.nixlore.dev>
References: <115248@nixpkgs.nixlore.dev> <115248.patch.5e00a59aa708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115248#discussion_r588913616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -124,8 +124,6 @@ in rustPlatform.buildRustPackage {
>      '';
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ Profpatsch ];
> -    # Aarch has test failures with how tree-sitter compiles the generated C files
> -    broken = stdenv.isAarch64;
>    };
>  
>  }

```suggestion
  };
}
```
