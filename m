From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Wed, 09 Sep 2020 17:28:55 +0000
Message-ID: <96882.rc485794779@nixpkgs.nixlore.dev>
In-Reply-To: <96882.rc485748078@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.rc485748078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r485794779
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,50 @@
> [...]
> +  description = "PrusaSlicer fork with more features and faster development cycle";
> +  override = super: {
> +    inherit version pname;
> +
> +    src = fetchFromGitHub {
> +      owner = "supermerill";
> +      repo = "SuperSlicer";
> +      sha256 = "sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=";

I did nix-prefetch-github, and on nix-unstable it always returns this type of hash
