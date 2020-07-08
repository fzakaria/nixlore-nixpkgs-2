From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Wed, 08 Jul 2020 13:47:50 +0000
Message-ID: <92220.rc451557524@nixpkgs.nixlore.dev>
In-Reply-To: <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.patch.9687fcb8afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r451557524
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/molly-brown/default.nix b/pkgs/servers/gemini/molly-brown/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  passthru.tests = {
> +    basic = nixosTests.molly-brown;
> +  };
> +
> +  meta = with lib; {
> +    description = "The Unsinkable Molly Brown: a full-featured Gemini server";

Don't repeat the name of the package: https://nixos.org/nixpkgs/manual/index.html#sec-standard-meta-attributes
