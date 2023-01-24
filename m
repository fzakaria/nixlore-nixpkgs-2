From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Tue, 24 Jan 2023 11:36:20 +0000
Message-ID: <211901.rc1085164579@nixpkgs.nixlore.dev>
In-Reply-To: <211901.rc1083301254@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.rc1083301254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1085164579
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
> @@ -1,39 +1,33 @@
> [...]
> +    rev = "60c376a5fda29835060687569cb212350a292116";
> +    sha256 = "sha256-vNG43sZy2wMetY5mbgxIoei5jCCj1f8vWiovWtwzbPc=";
>    };
>  
>    patches = [
>      # Test timeouts occasionally cause the build to fail
>      ./disable-test-timeouts.patch
>    ];

Added, thanks.
