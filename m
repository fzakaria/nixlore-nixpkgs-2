From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Sat, 28 Jan 2023 03:24:56 +0000
Message-ID: <212755.rc1089609262@nixpkgs.nixlore.dev>
In-Reply-To: <212755.rc1089117790@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.rc1089117790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1089609262
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "quantlib";
> +  version = "1.29";
> +
> +  outputs = ["lib" "dev" "out" "bin"];

sorry, my bad, It didn't work, you can remove `lib` 🤦 I should have checked
