From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: make the test-driver a python package
Date: Thu, 09 Dec 2021 16:32:12 +0000
Message-ID: <149329.rc765958949@nixpkgs.nixlore.dev>
In-Reply-To: <149329.rc765949987@nixpkgs.nixlore.dev>
References: <149329@nixpkgs.nixlore.dev> <149329.rc765949987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149329#discussion_r765958949
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +let
> +  ocrProg = tesseract4.override { enableLanguages = [ "eng" ]; };
> +  imagemagick_tiff = imagemagick_light.override { inherit libtiff; };
> +in
> +
> +with python3Packages;

reduced scope
