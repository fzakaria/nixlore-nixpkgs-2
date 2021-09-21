From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Tue, 21 Sep 2021 23:53:35 +0000
Message-ID: <138479.rc713495296@nixpkgs.nixlore.dev>
In-Reply-To: <138479.rc711997712@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.rc711997712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r713495296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/7.nix b/pkgs/development/libraries/proj/7.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  checkInputs = [ gtest ];
> +
> +  cmakeFlags = [
> +    "-DUSE_EXTERNAL_GTEST=ON"
> +  ];
> +
> +  doCheck = stdenv.is64bit;

I don't know the reason.
