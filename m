From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 29 Nov 2024 22:07:38 +0000
Message-ID: <122608.rc1863959450@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1846083445@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1846083445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1863959450
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flattenReferencesGraph/package.nix b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +in
> +pythonPackages.buildPythonApplication {
> +  version = "0.1.0";
> +  pname = "flatten-references-graph";
> +
> +  # Note: this uses only ./src/.gitignore
> +  src = nix-gitignore.gitignoreSource [ ] ./src;

done in 9ae0f7757760
