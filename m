From: "gin66" <gin66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Thu, 20 Jan 2022 21:50:02 +0000
Message-ID: <155149.rc789176951@nixpkgs.nixlore.dev>
In-Reply-To: <155149.rc788151872@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.rc788151872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r789176951
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # related to the Cargo.lock file
> +  cargoSha256 = "0wj6rlj5iyzgx5xxzd4mmza2kiwfnpyi918w7gb03hqppzd2xkrr";
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
> +
> +  # Test 01 tries to create a wireguard interface, which requires sudo.
> +  doCheck = false;

have set doCheck to true
