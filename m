From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: 1.16.2 -> 1.16.3
Date: Wed, 12 Oct 2022 11:45:28 +0000
Message-ID: <194859.rc993350283@nixpkgs.nixlore.dev>
In-Reply-To: <194859.patch.5f6c2f088e41@nixpkgs.nixlore.dev>
References: <194859@nixpkgs.nixlore.dev> <194859.patch.5f6c2f088e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194859#discussion_r993350283
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,23 +1,23 @@
> [...]
> -  vendorSha256 = "sha256-kczmoP32/V0HHeC3Mr+giuMB+McVTNeC2F+t1ohY4/U=";
> +  vendorSha256 = "sha256-9bgovXVj+qddfDSI4DTaNYH4H8Uc4DZqeVYG5TWXTNw=";
>  
>    ldflags = [ "-s" "-w" ];
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = temporal-cli;
> -  };

Was this removed intentionally?
