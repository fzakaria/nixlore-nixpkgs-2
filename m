From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 07:09:31 +0000
Message-ID: <95542.rc474453461@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r474453461
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -66,14 +72,126 @@ let
> [...]
> +      dependencies = [
> +      "core",
> +      ]
> +      EOF
> +    '';
> +  };
> +
> +  sysroot = let

I would say, move both `sysroot` and `sysrootSrc` to an external file.
