From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Thu, 08 Sep 2022 20:03:50 +0000
Message-ID: <186697.rc966373325@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc966094688@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc966094688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r966373325
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "sha256-bqEGRX6ihyrgmIxqkV9jr/2QfWM5LWnsjoGpTqK9qOc=";
> +  };
> +
> +  buildInputs = [
> +      pandoc
> +      deno
> +      esbuild
> +      makeWrapper

Well, pandoc is a runtime dependency and the documentation does not clarify if they need esbuild only during build time or/and it is a runtime dependency.
