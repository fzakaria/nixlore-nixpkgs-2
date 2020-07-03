From: "saulecabrera" <saulecabrera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asls: init at 0.4.0
Date: Fri, 03 Jul 2020 22:20:53 +0000
Message-ID: <91133.rc449712833@nixpkgs.nixlore.dev>
In-Reply-To: <91133.rc449710930@nixpkgs.nixlore.dev>
References: <91133@nixpkgs.nixlore.dev> <91133.rc449710930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91133#discussion_r449712833
X-GitHub-Login: saulecabrera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/asls/default.nix b/pkgs/development/tools/misc/asls/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "asls";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/saulecabrera/asls/releases/download/v0.3.0/bin.tar.gz";

Good point. Fixed!
