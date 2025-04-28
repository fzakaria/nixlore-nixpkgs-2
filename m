From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Mon, 28 Apr 2025 06:51:37 +0000
Message-ID: <243137.rc2062997168@nixpkgs.nixlore.dev>
In-Reply-To: <243137.patch.5b038ce1937b@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.patch.5b038ce1937b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r2062997168
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootcommander/package.nix b/pkgs/by-name/bo/bootcommander/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  libopenblt,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bootcommander";
> +  version = "1.15.00";

title says 1.17.00, here it is 1.15.00. also currently the latest tag is [openblt_v011901](https://github.com/feaser/openblt/releases/tag/openblt_v011901) so 1.19.01?
