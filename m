From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Tue, 01 Sep 2020 13:36:39 +0000
Message-ID: <96882.rc481142590@nixpkgs.nixlore.dev>
In-Reply-To: <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r481142590
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,48 @@
> [...]
> +  override = super: {
> +    inherit version pname;
> +
> +    src = fetchFromGitHub {
> +      owner = "supermerill";
> +      repo = "SuperSlicer";
> +      hash = "sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=";
> +      rev = "${version}";

`rev = version;` is more idiomatic
