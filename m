From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: 1.1.3 -> 1.1.4
Date: Thu, 21 Jul 2022 13:49:39 +0000
Message-ID: <182333.rc926700289@nixpkgs.nixlore.dev>
In-Reply-To: <182333.rc926674878@nixpkgs.nixlore.dev>
References: <182333@nixpkgs.nixlore.dev> <182333.rc926674878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182333#discussion_r926700289
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "1.1.4";
>  
>    src = fetchFromGitHub {
>      owner = "nowrep";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-iIV9ke2yPEt2Lf4bwiEHFip4tLhMS4raWGyCWpao74w=";
> +    sha256 = "sha256-jY78+sfAd62YnCssosLOLfxmdL6zkTEoeE58bQpswG4=";

> Hello, thanks for the review? Is there a reason to not use sha256 directly?

https://nixos.wiki/wiki/Nix_Hash#Usage
Since an SRI hash is used it would be better to use "hash" instead of "sha256"
