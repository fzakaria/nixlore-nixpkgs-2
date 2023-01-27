From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Fri, 27 Jan 2023 15:49:19 +0000
Message-ID: <212755.rc1089117790@nixpkgs.nixlore.dev>
In-Reply-To: <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.patch.5696ea6444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1089117790
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "quantlib";
> +  version = "1.29";
> +
> +  outputs = ["lib" "dev" "out" "bin"];

```suggestion
  outputs = [ "dev" "lib" "out" ];
```

> error: builder for '/nix/store/bmn5nknwvaf0n4cjj69bxkl637cf5sqm-quantlib-1.29.drv' failed to produce output path for output 'bin' at '/nix/store/bmn5nknwvaf0n4cjj69bxkl637cf5s
qm-quantlib-1.29.drv.chroot/nix/store/03ckjcp24qa64fg6k1jjaywi79920ghl-quantlib-1.29-bin'
