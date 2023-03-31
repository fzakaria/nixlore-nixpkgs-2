From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.7.2 -> 0.7.5
Date: Fri, 31 Mar 2023 22:12:39 +0000
Message-ID: <220714.rc1154947654@nixpkgs.nixlore.dev>
In-Reply-To: <220714.patch.a852c3656ac6@nixpkgs.nixlore.dev>
References: <220714@nixpkgs.nixlore.dev> <220714.patch.a852c3656ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220714#discussion_r1154947654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -1,20 +1,56 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/WayfireWM/wcm/releases/download/v${version}/wcm-${version}.tar.xz";
> -    sha256 = "19za1fnlf5hz4n4mxxwqcr5yxp6mga9ah539ifnjnqrgvj19cjlj";
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;

Does https://github.com/luispabon/wdisplays not provide a buildable library?
