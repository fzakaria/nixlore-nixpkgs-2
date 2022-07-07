From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Thu, 07 Jul 2022 22:16:24 +0000
Message-ID: <180507.rc916320129@nixpkgs.nixlore.dev>
In-Reply-To: <180507.rc916288709@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.rc916288709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r916320129
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scalp/default.nix b/pkgs/applications/science/math/scalp/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    ctest
> +  '';
> +

Indeed! We only need `doCheck = true;` then. Thanks!
