From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Wed, 22 Sep 2021 00:54:04 +0000
Message-ID: <136655.rc713515306@nixpkgs.nixlore.dev>
In-Reply-To: <136655.rc713509929@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev> <136655.rc713509929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#discussion_r713515306
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cutensor/default.nix b/pkgs/development/libraries/science/math/cutensor/default.nix
> @@ -33,5 +33,13 @@ rec {
> [...]
> +    cudatoolkit = cudatoolkit_11_3;
> +  };
> +
> +  cutensor_cudatoolkit_11_4 = cutensor_cudatoolkit_11_0.override {
> +    cudatoolkit = cudatoolkit_11_4;
> +  };
> +
> +  cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_4;

Ah good catch, applied your suggestion!
