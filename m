From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Wed, 23 Aug 2023 14:53:53 +0000
Message-ID: <246568.rc1303146542@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1303053540@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1303053540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1303146542
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  sourceRoot = "source/cpp";
> +
> +  makeFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    "ARCH=aarch64"
> +    "CROSS_COMPILE=aarch64-linux-gnu-"
> +  ];
> +
> +  installPhase = ''

Thanks, I forgot. They are added now.
