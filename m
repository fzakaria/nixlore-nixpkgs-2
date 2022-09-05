From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Mon, 05 Sep 2022 16:52:54 +0000
Message-ID: <187775.rc963053550@nixpkgs.nixlore.dev>
In-Reply-To: <187775.rc962376391@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.rc962376391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r963053550
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/common.nix b/pkgs/servers/http/pomerium/common.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +let
> +  version = "0.19.0";
> +  srcSha256 = "sha256:0s5ji1iywymzxlv89y3ivl5vngkifhbpidpwxdrh969l3c5r4klf";
> +  vendorSha256 = "sha256:1p78nb7bryvs7p5iq6ihylflyjia60x4hd9c62ffwz37dwqlbi33";
> +  yarnSha256 = "sha256:1n6swanrds9hbd4yyfjzpnfhsb8fzj1pwvvcg3w7b1cgnihclrmv";
> +in
> +{

@lukegb agree it's a little clunky -- I split the UI derivation out in an attempt to resolve the issue that adding package.json ended up resolving. Happy to recombine them before this is merged if that'd help.
