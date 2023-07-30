From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] alt-server: init at 0.0.5
Date: Sun, 30 Jul 2023 19:06:12 +0000
Message-ID: <246161.rc1278605072@nixpkgs.nixlore.dev>
In-Reply-To: <246161.rc1278601914@nixpkgs.nixlore.dev>
References: <246161@nixpkgs.nixlore.dev> <246161.rc1278601914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246161#discussion_r1278605072
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alt-server/default.nix b/pkgs/tools/misc/alt-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/NyaMisty/AltServer-Linux/releases/download/v${version}/AltServer-x86_64";
> +    sha256 = "sha256-C+fDrcaewRd6FQMrO443xdDk/vtHycQ5zWLCOLPqF/s=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''

Could you check that I have implemented this correctly in [this](https://github.com/NixOS/nixpkgs/pull/246161/commits/ac5f658cb2326880f473bcf6959fd043f58fee1e) commit?
