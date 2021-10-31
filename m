From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octofetch: init at 0.3.1
Date: Sun, 31 Oct 2021 20:31:11 +0000
Message-ID: <143831.rc739872446@nixpkgs.nixlore.dev>
In-Reply-To: <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
References: <143831@nixpkgs.nixlore.dev> <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143831#discussion_r739872446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octofetch/default.nix b/pkgs/tools/misc/octofetch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    export OPENSSL_DIR=${openssl.dev}
> +    export OPENSSL_LIB_DIR=${openssl.out}/lib
> +  '';
> +
> +  meta = with lib; {
> +    description = "Github user information on terminal";
> +    homepage = "https://github.com/azur1s/octofetch";
> +    license = licenses.mit; # currently no license

```suggestion
    license = licenses.mit;
```

upstream repo is MIT and no license is equal to unfree.
