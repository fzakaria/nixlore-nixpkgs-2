From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Mon, 24 May 2021 20:22:36 +0000
Message-ID: <124042.rc638248731@nixpkgs.nixlore.dev>
In-Reply-To: <124042.rc637717914@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.rc637717914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r638248731
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # The fork mentioned in the issue could be used, but I don't know how updated it is and will be.
> +  src = fetchFromGitHub {
> +    owner = "ryanoasis";
> +    repo = "nerd-fonts";
> +    rev = version;
> +    sha256 = "sha256-j0cLZHOLyoItdvLOQVQVurY3ARtndv0FZTynaYJPR9E=";
> +  };
> +

I noticed that youtube-dl uses buildPythonPackage. Is there a difference between them?
