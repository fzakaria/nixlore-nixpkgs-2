From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Tue, 01 Sep 2020 14:02:10 +0000
Message-ID: <96882.rc481160741@nixpkgs.nixlore.dev>
In-Reply-To: <96882.rc481144944@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.rc481144944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r481160741
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "super-slicer";
> +  override = super: {
> +    inherit version pname;
> +
> +    src = fetchFromGitHub {
> +      owner = "supermerill";
> +      repo = "SuperSlicer";
> +      hash = "sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=";

that's true, but since even "nix-prefetch-github" started throwing those hashes instead on sha256, I just sticked with that, and replaced "sha256 =" with "hash =" to avoid redundancy)
