From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Sun, 13 Nov 2022 09:25:16 +0000
Message-ID: <178894.rc1020869722@nixpkgs.nixlore.dev>
In-Reply-To: <178894.rc1020809267@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev> <178894.rc1020809267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#discussion_r1020869722
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      else
> +        "arm64"
> +    }"
> +    "-DENABLE_CLI=ON"
> +  ];
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake clang openpam ];

Okay, tried it. Works. Good catch.
