From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fls: init at 2022-10-25
Date: Sat, 10 Feb 2024 10:41:14 +0000
Message-ID: <222870.rc1485052537@nixpkgs.nixlore.dev>
In-Reply-To: <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev> <222870.patch.718cf38165a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870#discussion_r1485052537
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  rustPlatform = makeRustPlatform {
> +    cargo = rust-bin.nightly.latest.default;
> +    rustc = rust-bin.nightly.latest.default;
> +  };
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "fls";
> +  version = "8ef20e65c91e92bf22eff588ed57a19c3ed067b8";

use `unstable-yy-mm-dd`
