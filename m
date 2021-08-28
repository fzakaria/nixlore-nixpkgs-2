From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python3Packages.versiontag: init at 1.2.0
Date: Sat, 28 Aug 2021 12:33:58 +0000
Message-ID: <135668.rc697864384@nixpkgs.nixlore.dev>
In-Reply-To: <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
References: <135668@nixpkgs.nixlore.dev> <135668.patch.d60f63ec966a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135668#discussion_r697864384
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versiontag/default.nix b/pkgs/development/python-modules/versiontag/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "versiontag";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "thelabnyc";
> +    repo = "python-versiontag";
> +    rev = "r1.2.0";

I'd suggest using `"r${version}"` for easier bumping.
