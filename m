From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:13:49 +0000
Message-ID: <138479.rc711997712@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.cb1fc48dcef7@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.cb1fc48dcef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711997712
X-GitHub-Login: SuperSandro2000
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

Please add a comment why the tests do not work on 32 bit.
