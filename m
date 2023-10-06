From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 34.0.1 -> 34.0.4
Date: Fri, 06 Oct 2023 19:41:00 +0000
Message-ID: <256092.rc1349246951@nixpkgs.nixlore.dev>
In-Reply-To: <256092.rc1349150426@nixpkgs.nixlore.dev>
References: <256092@nixpkgs.nixlore.dev> <256092.rc1349150426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256092#discussion_r1349246951
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,33 +9,17 @@ in
> [...]
> -
> -  nativeBuildInputs = [ cmake pkg-config perl go ];
> +  nativeBuildInputs = [ cmake ninja pkg-config perl go ];
>    buildInputs = [ protobuf zlib gtest brotli lz4 zstd libusb1 pcre2 ];
>    propagatedBuildInputs = [ pythonEnv ];
>  
> -  # Don't try to fetch any Go modules via the network:
> -  GOFLAGS = [ "-mod=vendor" ];

@fin444 Agreed. I've completed the commit message, and rebased the patch onto master.
