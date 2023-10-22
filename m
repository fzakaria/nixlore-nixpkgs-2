From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Sun, 22 Oct 2023 10:28:25 +0000
Message-ID: <240329.rc1367878976@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.3fae5c931ee9@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.3fae5c931ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1367878976
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anchor-kr/default.nix b/pkgs/development/python-modules/anchor-kr/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "justfoolingaround";
> +    repo = "anchor";
> +    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/anchor/issues/1
> +    rev = "4cedb6a51877ed3a292cad61eb19013382915e86";
> +    hash = "sha256-t75IFBSz6ncHRqXRxbrM9EQdr8xPXjSd9di+/y2LegE=";
> +  };
> +
> +  format = "setuptools";

please also move format up
