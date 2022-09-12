From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 12 Sep 2022 10:54:42 +0000
Message-ID: <186697.rc968268891@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc967966285@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc967966285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r968268891
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quarto";
> +  version = "1.0.38";
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${version}/quarto-${version}-linux-amd64.tar.gz";
> +    sha256 = "sha256-bqEGRX6ihyrgmIxqkV9jr/2QfWM5LWnsjoGpTqK9qOc=";
> +  };

You double semi-coloned the URL again btw
