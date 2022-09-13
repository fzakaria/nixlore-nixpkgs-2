From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: add darwin support
Date: Tue, 13 Sep 2022 21:35:09 +0000
Message-ID: <189206.rc970102286@nixpkgs.nixlore.dev>
In-Reply-To: <189206.rc969356433@nixpkgs.nixlore.dev>
References: <189206@nixpkgs.nixlore.dev> <189206.rc969356433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189206#discussion_r970102286
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,100 +1,119 @@
> [...]
> +      xorg.libXext
> +      xorg.libXi
> +      xorg.libXrender
> +      xorg.libXtst
> +      xorg.libXxf86vm
> +    ];
> +
> +    fixupPhase = ''

This commit doesn't change anything on the Linux side, which I haven't touched and don't want to target in this pull request.
