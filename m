From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytone-emu: init at unstable-2023-06-15
Date: Wed, 09 Aug 2023 14:09:35 +0000
Message-ID: <237890.rc1288548255@nixpkgs.nixlore.dev>
In-Reply-To: <237890.rc1288217777@nixpkgs.nixlore.dev>
References: <237890@nixpkgs.nixlore.dev> <237890.rc1288217777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237890#discussion_r1288548255
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/anytone-emu/default.nix b/pkgs/applications/radio/anytone-emu/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation

Thanks for the review, I applied your suggestions :heart:
