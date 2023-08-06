From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: unstable-2022-10-03 -> 0.1.0
Date: Sun, 06 Aug 2023 09:55:27 +0000
Message-ID: <246779.rc1285186583@nixpkgs.nixlore.dev>
In-Reply-To: <246779.patch.7674ec8676fb@nixpkgs.nixlore.dev>
References: <246779@nixpkgs.nixlore.dev> <246779.patch.7674ec8676fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246779#discussion_r1285186583
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/bitwuzla/default.nix b/pkgs/applications/science/logic/bitwuzla/default.nix
> @@ -2,62 +2,67 @@
> [...]
> -    rev = "3bc0f9f1aca04afabe1aff53dd0937924618b2ad";
> -    hash = "sha256-UXZERl7Nedwex/oUrcf6/GkDSgOQ537WDYm117RfvWo=";
> +    rev = "${version}";
> +    hash = "sha256-+c7fOuQUXtPq0GL/AXH4PjRQL1VDtB2RBSm2xlCtLH4=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ python3 meson ninja pkg-config git gtest ];

gtest is presumably a nativeCheckInput
