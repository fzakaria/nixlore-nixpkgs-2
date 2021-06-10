From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfsprogs: init at 2021.05.07
Date: Thu, 10 Jun 2021 22:19:21 +0000
Message-ID: <126394.rc649569228@nixpkgs.nixlore.dev>
In-Reply-To: <126394.rc649451199@nixpkgs.nixlore.dev>
References: <126394@nixpkgs.nixlore.dev> <126394.rc649451199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126394#discussion_r649569228
X-GitHub-Login: Luflosi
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

Thank you.
Please double-check, that I fixed it correctly.
