From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: init at 0.8.1
Date: Mon, 21 Sep 2020 07:32:00 +0000
Message-ID: <98307.rc491840039@nixpkgs.nixlore.dev>
In-Reply-To: <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
References: <98307@nixpkgs.nixlore.dev> <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98307#discussion_r491840039
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    "-DAVIF_CODEC_AOM=ON"
> +    "-DAVIF_CODEC_DAV1D=ON"
> +    "-DAVIF_BUILD_APPS=ON"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkgconfig

please use `pkg-config`, pkgsconfig is an alias for historical reasons.
