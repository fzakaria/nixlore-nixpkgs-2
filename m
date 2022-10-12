From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: 0.2.20 -> 0.2.21
Date: Wed, 12 Oct 2022 11:39:48 +0000
Message-ID: <195645.rc993345532@nixpkgs.nixlore.dev>
In-Reply-To: <195645.patch.fa2021c7b699@nixpkgs.nixlore.dev>
References: <195645@nixpkgs.nixlore.dev> <195645.patch.fa2021c7b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195645#discussion_r993345532
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
> @@ -10,37 +10,28 @@
> [...]
>    nativeBuildInputs = [ pkg-config clang ];
>  
>    configurePhase = ''
>      export LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib"
>    '';
>  
> -  cargoSha256 = "U/2dAmFmW6rQvojaKSDdO+/WzajBJmhOZWvzwdiYBm0=";
> +  cargoSha256 = "sha256-MPji87jYJjYtDAXO+v/Z4XRtCKo+ftsNvmlBrM9iMTk=";

Same as above.
```suggestion
  cargoHash = "sha256-MPji87jYJjYtDAXO+v/Z4XRtCKo+ftsNvmlBrM9iMTk=";
```
