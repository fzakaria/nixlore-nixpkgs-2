From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 20:53:21 +0000
Message-ID: <186697.rc967701896@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc967680987@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc967680987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967701896
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quarto";
> +  version = "1.0.38";
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${version}/quarto-${version}-linux-amd64.tar.gz";
> +    sha256 = "sha256-bqEGRX6ihyrgmIxqkV9jr/2QfWM5LWnsjoGpTqK9qOc=";
> +  };

Well, that is the name of the repo not of the software.
