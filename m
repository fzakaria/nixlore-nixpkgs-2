From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curie: init at 1.0
Date: Mon, 22 Mar 2021 05:16:58 +0000
Message-ID: <117103.rc598430029@nixpkgs.nixlore.dev>
In-Reply-To: <117103.rc598302918@nixpkgs.nixlore.dev>
References: <117103@nixpkgs.nixlore.dev> <117103.rc598302918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117103#discussion_r598430029
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/curie/default.nix b/pkgs/data/fonts/curie/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +let
> +  version = "1.0";
> +in fetchurl rec {
> +  name = "curie-${version}";
> +
> +  url = "https://github.com/NerdyPepper/curie/releases/download/v${version}/curie-v${version}.tar.gz";
> +
> +  downloadToTemp = true;

without it I get `mkdir: cannot create directory '/nix/store/zxg3pw39mca775fzffg6jzvpzirpw0qm-curie-1.0': Not a directory`
