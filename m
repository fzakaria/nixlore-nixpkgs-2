From: "anonrig" <anonrig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada-url: init at 2.1.0
Date: Fri, 21 Apr 2023 00:13:29 +0000
Message-ID: <227030.rc1173192396@nixpkgs.nixlore.dev>
In-Reply-To: <227030.rc1173104550@nixpkgs.nixlore.dev>
References: <227030@nixpkgs.nixlore.dev> <227030.rc1173104550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227030#discussion_r1173192396
X-GitHub-Login: anonrig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ada-url/default.nix b/pkgs/development/libraries/ada-url/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-jIXZ8TSLMucwvZc+PMQvNBjvhv2S/0Dh6qTTazYv90A=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace tools/CMakeLists.txt \
> +      --replace "import_dependency(cxxopts" "#import_dependency(cxxopts" \
> +      --replace "add_dependency(cxxopts)" "find_package(cxxopts REQUIRED)"
> +  '';

I just released `v2.2.0`. Can you update your PR @marsam?
