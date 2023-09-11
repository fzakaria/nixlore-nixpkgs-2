From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Mon, 11 Sep 2023 16:49:59 +0000
Message-ID: <252218.rc1321824241@nixpkgs.nixlore.dev>
In-Reply-To: <252218.rc1320882951@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.rc1320882951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1321824241
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "OpenUSD";
> +  version = "23.08";
> +  src = fetchFromGitHub {
> +    owner = "PixarAnimationStudios";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-3wM6stJnpznTU7Lb0vAdeO0/cr8n9rhvPZgT7PGAe04=";

My apologies, looks like I was indeed still building the last release.
