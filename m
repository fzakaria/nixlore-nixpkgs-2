From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Thu, 03 Mar 2022 01:17:00 +0000
Message-ID: <162007.rc818235508@nixpkgs.nixlore.dev>
In-Reply-To: <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r818235508
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.2.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "papojari";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1bgk4HxWdefhNFeEQrg9Jvj3aMvzFfIJl+eYK/AgX5g=";

If you update a version, you also need to update `sha256`.
