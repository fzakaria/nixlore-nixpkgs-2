From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iay: init at 0.4.0
Date: Sun, 18 Dec 2022 12:55:22 +0000
Message-ID: <206688.rc1051595292@nixpkgs.nixlore.dev>
In-Reply-To: <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
References: <206688@nixpkgs.nixlore.dev> <206688.patch.1bf3622e485e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206688#discussion_r1051595292
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/iay/default.nix b/pkgs/tools/misc/iay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, Cocoa
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "iay";
> +  version = "0.4.0";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [

`src` should be here, instead of `buildInputs`
