From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-youtube: init at 0.9.0
Date: Sun, 16 Jul 2023 22:11:39 +0000
Message-ID: <242567.rc1264754732@nixpkgs.nixlore.dev>
In-Reply-To: <242567.patch.1ea6bd071f9f@nixpkgs.nixlore.dev>
References: <242567@nixpkgs.nixlore.dev> <242567.patch.1ea6bd071f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242567#discussion_r1264754732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sns-sdks";
> +    repo = "python-youtube";
> +    rev = "v${version}";
> +    hash = "sha256-uimipYgf8nfYd1J/K6CStbzIkQiRSosu7/yOfgXYCks=";
> +  };
> +
> +  postPatch = ''

Please try to upstream this
