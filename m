From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox, firefox-bin: 88.0 -> 88.0.1, firefox-esr: 78.10.0esr -> 78.10.1esr
Date: Wed, 05 May 2021 02:15:05 +0000
Message-ID: <121755.rc626216530@nixpkgs.nixlore.dev>
In-Reply-To: <121755.rc626193224@nixpkgs.nixlore.dev>
References: <121755@nixpkgs.nixlore.dev> <121755.rc626193224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121755#discussion_r626216530
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -7,10 +7,10 @@ in
> [...]
>    firefox = common rec {
>      pname = "firefox";
> -    ffversion = "88.0";
> +    ffversion = "88.0.1";
>      src = fetchurl {
>        url = "mirror://mozilla/firefox/releases/${ffversion}/source/firefox-${ffversion}.source.tar.xz";
> -      sha512 = "f58f44f2f0d0f54eae5ab4fa439205feb8b9209b1bf2ea2ae0c9691e9e583bae2cbd4033edb5bdf4e37eda5b95fca688499bed000fe26ced8ff4bbc49347ce31";
> +      sha512 = "0sakkl4bsjcl7bq08dgvmqjpcz2i5h7bmbf4miv61x25zg50g3k5rppcmw5p7f4hl5z9dx36dng3z0qcffpj7gfhdf257x41fazrmz2";

Updated the hash.
