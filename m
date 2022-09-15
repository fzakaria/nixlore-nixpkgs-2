From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] antlr4_11: init
Date: Thu, 15 Sep 2022 08:57:54 +0000
Message-ID: <191299.rc971719255@nixpkgs.nixlore.dev>
In-Reply-To: <191299.patch.35dd06d6e75b@nixpkgs.nixlore.dev>
References: <191299@nixpkgs.nixlore.dev> <191299.patch.35dd06d6e75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191299#discussion_r971719255
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.11.nix b/pkgs/development/tools/parsing/antlr/4.11.nix
> @@ -0,0 +1,96 @@
> [...]
> +        lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.CoreFoundation;
> +
> +      cmakeFlags = [
> +        # Generate CMake config files, which are not installed by default.
> +	"-DANTLR4_INSTALL=on"
> +
> +        # Disable tests, since they require downloading googletest, which is
> +	# not available in a sandboxed build.

Oops, noticed that there are some formatting issues here. Will fix tomorrow.
