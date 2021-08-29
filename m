From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: init at 1.1.0
Date: Sun, 29 Aug 2021 13:49:23 +0000
Message-ID: <136096.rc698019414@nixpkgs.nixlore.dev>
In-Reply-To: <136096.patch.55db19965089@nixpkgs.nixlore.dev>
References: <136096@nixpkgs.nixlore.dev> <136096.patch.55db19965089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136096#discussion_r698019414
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/akkuscm/akku/-/archive/v${version}/akku-v${version}.tar.gz";
> +    sha256 = "1ddxg2vk7rl9a7mqix05qxpvric5p5rl6w4qcm8abvgg39w2nbjp";
> +  };
> +
> +  patches = [
> +    (substituteAll {

would be nice to have a patch comment
