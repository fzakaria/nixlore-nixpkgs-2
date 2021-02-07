From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.6.0 -> 0.7.0
Date: Sun, 07 Feb 2021 20:01:42 +0000
Message-ID: <112326.rc571682948@nixpkgs.nixlore.dev>
In-Reply-To: <112326.patch.c841a939c806@nixpkgs.nixlore.dev>
References: <112326@nixpkgs.nixlore.dev> <112326.patch.c841a939c806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112326#discussion_r571682948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -1,16 +1,14 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "WayfireWM";
> -    repo = "wcm";
> -    rev = "v${version}";
> -    sha256 = "1b22gymqfn0c49nf39676q5bj25rxab874iayiq31cmn14r30dyg";
> +  src = fetchurl {
> +    url = "https://github.com/WayfireWM/wcm/releases/download/v${version}/wcm-${version}.tar.xz";

Whats the difference between this download and the github repo?
