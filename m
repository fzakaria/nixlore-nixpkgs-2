From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Thu, 03 Nov 2022 19:06:26 +0000
Message-ID: <181787.rc1013301087@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1013301087
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rsocket-cpp/default.nix b/pkgs/development/libraries/rsocket-cpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_EXAMPLES=off"
> +    "-DBUILD_TESTS=off"
> +    "-Wno-dev"
> +  ];
> +
> +  buildInputs = [
> +    fmt_8

Why does it depend on `fmt_8` while other packages depend on `fmt_9`? Would there be any conflict?
