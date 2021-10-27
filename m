From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Wed, 27 Oct 2021 19:34:18 +0000
Message-ID: <137707.rc737784543@nixpkgs.nixlore.dev>
In-Reply-To: <137707.rc737783172@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.rc737783172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r737784543
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
> @@ -0,0 +1,157 @@
> [...]
> +  patches = [
> +    # patch to fix python-test
> +    ./darwin.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    autoconf # for vendored jemalloc

usually that's an upstream issue.
