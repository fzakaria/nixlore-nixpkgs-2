From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: make Nix download the source
Date: Tue, 06 Apr 2021 14:21:24 +0000
Message-ID: <118665.rc607894657@nixpkgs.nixlore.dev>
In-Reply-To: <118665.patch.57ced14370da@nixpkgs.nixlore.dev>
References: <118665@nixpkgs.nixlore.dev> <118665.patch.57ced14370da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118665#discussion_r607894657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/input-fonts/default.nix b/pkgs/data/fonts/input-fonts/default.nix
> @@ -1,31 +1,76 @@
> [...]
> +
> +    You can express acceptance by setting acceptLicense to true in your
> +    configuration. Note that this is not a free license so it requires allowing
> +    unfree licenses.
> +
> +    configuration.nix:
> +      nixpkgs.config.allowUnfree = true;
> +      nixpkgs.config.input-fonts.acceptLicense = true;

First time I see that you need to explicitly accept a license. Isn't allowUnfree enough?

Edit: Oh this is a custom check.
