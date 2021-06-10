From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfsprogs: init at 2021.05.07
Date: Thu, 10 Jun 2021 19:07:38 +0000
Message-ID: <126394.rc649451199@nixpkgs.nixlore.dev>
In-Reply-To: <126394.patch.5d06ef0e1ece@nixpkgs.nixlore.dev>
References: <126394@nixpkgs.nixlore.dev> <126394.patch.5d06ef0e1ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126394#discussion_r649451199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfsprogs/default.nix b/pkgs/tools/filesystems/apfsprogs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "d360211a30608a907e3ee8ad4468d606c40ec2d7";
> +    sha256 = "sha256-SeFs/GQfIEvnxERyww+mnynjR7E02DdtBA6JsknEM+Q=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C apfsck
> +    make -C mkapfs

This is ignoring makeFlags.
