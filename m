From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Tue, 13 Sep 2022 17:38:29 +0000
Message-ID: <187607.rc969911075@nixpkgs.nixlore.dev>
In-Reply-To: <187607.patch.71249330b355@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.patch.71249330b355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r969911075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "jfecher";
> +    repo = "ante";
> +    rev = "8b708d549c213c34e4ca62d31cf0dd25bfa7b548";
> +    sha256 = "sha256-s8nDuG32lI4pBLsOzgfyUGpc7/r0j4EhzH54ErBK7A0=";
> +  };
> +  cargoSha256 = "sha256-29D7kPG7vop9lIxWQnaHkCTRY8YsCjERRCOvbU7oemQ=";
> +
> +  nativeBuildInputs = [ llvmPackages_13.llvm ];

Isn't this included in rust already?
