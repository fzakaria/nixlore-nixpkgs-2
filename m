From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscale: Init at 0.51.0
Date: Sat, 03 Jul 2021 03:00:06 +0000
Message-ID: <129005.rc663307663@nixpkgs.nixlore.dev>
In-Reply-To: <129005.patch.dcd1a5d673dd@nixpkgs.nixlore.dev>
References: <129005@nixpkgs.nixlore.dev> <129005.patch.dcd1a5d673dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129005#discussion_r663307663
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pscale/default.nix b/pkgs/development/tools/pscale/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "sha256-3VP2fluQLZs4nWT3O6NmCFxrqKw0/j3ASNxtbXHlZEA=";
> +
> +  meta = with lib; {
> +    homepage = "https://www.planetscale.com/";
> +    changelog = "https://github.com/planetscale/cli/releases/tag/v${version}";
> +    description = "The CLI for PlanetScale Database";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ pimeys ];

technically you only need `with maintainers; [ pimeys ];` here, which seems to be what's generally done...
