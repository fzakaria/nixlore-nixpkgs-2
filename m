From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hex: init at 0.4.2
Date: Tue, 20 Sep 2022 22:39:38 +0000
Message-ID: <190813.rc975869788@nixpkgs.nixlore.dev>
In-Reply-To: <190813.rc967882173@nixpkgs.nixlore.dev>
References: <190813@nixpkgs.nixlore.dev> <190813.rc967882173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190813#discussion_r975869788
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hex/default.nix b/pkgs/tools/misc/hex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "hex";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sitkevij";
> +    repo = "hex";
> +    rev = "v${version}";
> +    sha256 = "sha256-mxKjiciejnOTbSkCzOWdAtysRAnEv4JgntPS1qM9og8=";

> Since https://github.com/NixOS/rfcs/pull/131 is soon to be implemented

This isn't true, it doesn't even have a shepherd yet. Why do you think this is the case, is there a misunderstanding somewhere?
