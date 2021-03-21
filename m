From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curie: init at 1.0
Date: Sun, 21 Mar 2021 16:18:22 +0000
Message-ID: <117103.rc598302918@nixpkgs.nixlore.dev>
In-Reply-To: <117103.patch.258ade52ea54@nixpkgs.nixlore.dev>
References: <117103@nixpkgs.nixlore.dev> <117103.patch.258ade52ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117103#discussion_r598302918
X-GitHub-Login: SuperSandro2000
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

Why is this required?
