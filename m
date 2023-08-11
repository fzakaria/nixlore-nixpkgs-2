From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Fri, 11 Aug 2023 14:15:33 +0000
Message-ID: <245719.rc1291396199@nixpkgs.nixlore.dev>
In-Reply-To: <245719.rc1290643244@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev> <245719.rc1290643244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1291396199
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djent/default.nix b/pkgs/tools/misc/djent/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-inMh7l/6LlrVnIin+L+fj+4Lchk0Xvt09ngVrCuvphE=";
> +  };
> +
> +  buildInputs = [ mpfr ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp djent $out/bin

Also done
