From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vendor: init at 1.2.0
Date: Wed, 26 May 2021 09:06:21 +0000
Message-ID: <124422.rc639540264@nixpkgs.nixlore.dev>
In-Reply-To: <124422.rc639334501@nixpkgs.nixlore.dev>
References: <124422@nixpkgs.nixlore.dev> <124422.rc639334501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124422#discussion_r639540264
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix b/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "git-vendor";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "brettlangdon";
> +    repo = "git-vendor";
> +    rev = "v${version}";
> +    inherit sha256;

Can you please stop that? It’s annoying to no end.
