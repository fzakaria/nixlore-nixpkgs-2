From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Wed, 07 Sep 2022 18:34:31 +0000
Message-ID: <188345.rc965158385@nixpkgs.nixlore.dev>
In-Reply-To: <188345.rc960137216@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.rc960137216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r965158385
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    python3Packages.psutil
> +    python3Packages.dill
> +  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Accelerate;
> +
> +  cmakeFlags = [
> +    "-DOPENTURNS_SYSCONFIG_PATH=$out/etc"
> +    "-DUSE_SPHINX=OFF"
> +    "-DCMAKE_UNITY_BUILD=ON -DCMAKE_UNITY_BUILD_BATCH_SIZE=32"

✅
