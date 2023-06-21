From: "jacksmithinsulander" <jacksmithinsulander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] zenroom: init at 3.5.0
Date: Wed, 21 Jun 2023 19:12:45 +0000
Message-ID: <238578.rc1237539575@nixpkgs.nixlore.dev>
In-Reply-To: <238578.rc1237437494@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev> <238578.rc1237437494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578#discussion_r1237539575
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zenroom";
> +  version = "3.5.0";
> +
> +  src = fetchurl {
> +    url = "https://files.dyne.org/zenroom/nightly/zenroom-linux-amd64";
> +    hash = "sha256-9xhQPrez4pk1zCzCyBqmNF/mkfChcA38p/s8//AwpZ8=";
> +  };

I tried to use that at first, but I had a lot of issues with building it using cmake
