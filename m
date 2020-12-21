From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Mon, 21 Dec 2020 16:22:51 +0000
Message-ID: <106599.rc546800007@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc546440358@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc546440358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r546800007
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/srcs.nix b/pkgs/applications/radio/gnuradio/pkgs/srcs.nix
> @@ -0,0 +1,113 @@
> +{ lib
> +, ver
> +# Needed for fetching sources
> +, pkgs

Would it work to call `./pkgs/srcs.nix` with `callPackages` instead of `import`?
Otherwise I would go with your suggestion no 2, to put the sources inside the package derivations themselves. That is more compact and more readable?
