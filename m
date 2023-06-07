From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondir: init at 0.2.3
Date: Wed, 07 Jun 2023 17:53:43 +0000
Message-ID: <236218.rc1221974480@nixpkgs.nixlore.dev>
In-Reply-To: <236218.patch.05d2db449848@nixpkgs.nixlore.dev>
References: <236218@nixpkgs.nixlore.dev> <236218.patch.05d2db449848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236218#discussion_r1221974480
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ondir/default.nix b/pkgs/tools/misc/ondir/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alecthomas";
> +    repo = "ondir";
> +    rev = "55279f0366c32e4295c9f114cbee5ac7776e4d53";
> +    hash = "sha256-Ds2raQv8txc1+unjJsdmEgoqno3sCTFZt3Cw4eQ8Nwo=";
> +  };
> +
> +  installPhase = ''

Missing hooks.
