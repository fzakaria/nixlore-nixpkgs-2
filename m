From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Sat, 17 Apr 2021 17:36:55 +0000
Message-ID: <118007.rc615281863@nixpkgs.nixlore.dev>
In-Reply-To: <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.patch.be13d6aa35c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r615281863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/innernet/default.nix b/pkgs/tools/networking/innernet/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-OomCSA02ypFVzkYMcmkFREWB6x7oxgpt7x2zRANIDMw=";
> +  };
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  nativeBuildInputs = with llvmPackages; [ llvm clang ];
> +  buildInputs = [ sqlite ] ++ lib.optionals stdenv.isDarwin [ Security ];
> +  cargoSha256 = "sha256-xNw3IMnWKMlOijohurLoaYmSnqY/+doTm9wDIl5AMxc=";

```suggestion
  cargoSha256 = "sha256-GYNk3j8fjKSo3Qk6Qy0l6kNINK3FxlSYoEkJSx7kVpk=";
```
