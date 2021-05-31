From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Mon, 31 May 2021 15:56:26 +0000
Message-ID: <108055.rc642577898@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r642577898
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "pihole-ftl";
> +  version = "5.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "FTL";
> +    rev = "v${version}";
> +    sha512 = "1ybf71jwr781c7q3xvjla2vhnarba6dpp94ghzd31vhdc038g36f0ad2xp3hh8bk1hmlwzzqpcd5pl23w0f4b19kgms4cbk8rh6nvpr";

Any reason why you chose `sha512`? Nixpkgs usually defaults to `sha256`.

It doesn't matter (I don't think); just curious.
