From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 23 Feb 2023 16:39:15 +0000
Message-ID: <217753.rc1115963937@nixpkgs.nixlore.dev>
In-Reply-To: <217753.rc1115909089@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.rc1115909089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1115963937
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    xorg.libX11
> +    xorg.libSM
> +    xorg.libICE
> +    xorg.libXext
> +    xorg.xcbutilwm
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.xcbutilrenderutil

There's no consensus in the existing code base on using `with xorg;`
