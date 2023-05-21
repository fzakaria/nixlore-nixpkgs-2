From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: init at 1.5.3
Date: Sun, 21 May 2023 14:16:27 +0000
Message-ID: <232897.rc1199774993@nixpkgs.nixlore.dev>
In-Reply-To: <232897.rc1199688314@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev> <232897.rc1199688314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897#discussion_r1199774993
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ocl-icd
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    OpenCL
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://cnugteren.github.io/clblast";
> +    description = "The tuned OpenCL BLAS library";

Added
