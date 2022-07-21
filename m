From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: 1.1.3 -> 1.1.4
Date: Thu, 21 Jul 2022 13:53:50 +0000
Message-ID: <182333.rc926705122@nixpkgs.nixlore.dev>
In-Reply-To: <182333.rc926674878@nixpkgs.nixlore.dev>
References: <182333@nixpkgs.nixlore.dev> <182333.rc926674878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182333#discussion_r926705122
X-GitHub-Login: AtilaSaraiva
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

Hm, well the generated code is the same, but if you insist on it, I guess I don't mind changing it.
