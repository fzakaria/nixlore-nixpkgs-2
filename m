From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.coincurve: 17.0.0 -> 18.0.0
Date: Tue, 24 Jan 2023 14:55:17 +0000
Message-ID: <206150.rc1085441183@nixpkgs.nixlore.dev>
In-Reply-To: <206150.patch.e585a385602c@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev> <206150.patch.e585a385602c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150#discussion_r1085441183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -4,27 +4,22 @@
> [...]
> +    sha256 = "sha256-wYJIMCoo6ryeQN4ZnvEkJ5/332+AkaOwgplDuQQC5MU=";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
>    configureFlags = [
>      "--enable-benchmark=no"
>      "--enable-exhaustive-tests=no"

```suggestion
    "--enable-exhaustive-tests=no"
    "--enable-module-recovery"
```
