From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Sun, 18 Jun 2023 09:29:25 +0000
Message-ID: <225549.rc1233237568@nixpkgs.nixlore.dev>
In-Reply-To: <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev> <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549#discussion_r1233237568
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -2,25 +2,32 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-oUcQKpZqqb8wZDpdFfpxLpwdfQlokJE5bsoPwxh+JMM=";
> +    hash = "sha256-pjyS0H25wdcexpzZ2vVzGTwDPzyvA9PDgzz81yLGTOY=";
>    };
>  
> -  cargoHash = "sha256-ZFrIlNysjlXI8n78N2Hkff6gAplipxSQXUWG8HJq8fs=";
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl libgit2_1_5 ];

Shouldn't libgit be in nativebuildinputs?
