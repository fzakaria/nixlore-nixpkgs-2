From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: init at 8.33.0
Date: Mon, 22 Aug 2022 21:11:49 +0000
Message-ID: <184670.rc951917772@nixpkgs.nixlore.dev>
In-Reply-To: <184670.patch.45bc6744b2f2@nixpkgs.nixlore.dev>
References: <184670@nixpkgs.nixlore.dev> <184670.patch.45bc6744b2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184670#discussion_r951917772
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-EQyfuxqznEZUJDw28Bi8+g5vaxCvB0OOS4T+uECkIFM=";
> +  };
> +
> +  vendorSha256 = "sha256-t4FpvXsGVsTYoGM8wY2JelscnlmDzrLMPYk7zGUfo58=";
> +
> +  prePatch = ''

Does sourceRoot = "source/src"; work here too?
