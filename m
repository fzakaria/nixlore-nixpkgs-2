From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 12 Sep 2022 06:13:20 +0000
Message-ID: <186697.rc968018164@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc968017063@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc968017063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r968018164
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sha256 = "sha256-bqEGRX6ihyrgmIxqkV9jr/2QfWM5LWnsjoGpTqK9qOc=";
> +  };
> +
> +  buildInputs = [
> +      pandoc
> +      deno
> +      esbuild
> +      makeWrapper

`pandoc`, `deno`, `esbuild` can be hooked into `QUARTO_*` environment variables, so I think they are not needed in buildInputs.
