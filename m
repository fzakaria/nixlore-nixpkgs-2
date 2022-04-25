From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby-zest: 3.0.5 -> 3.0.6
Date: Mon, 25 Apr 2022 19:18:12 +0000
Message-ID: <170280.rc857950216@nixpkgs.nixlore.dev>
In-Reply-To: <170280.patch.2ca690cab4f6@nixpkgs.nixlore.dev>
References: <170280@nixpkgs.nixlore.dev> <170280.patch.2ca690cab4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170280#discussion_r857950216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest/default.nix
> @@ -55,22 +56,21 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = "${pname}-build";
>      rev = version;
> -    sha256 = "0fxljrgamgz2rm85mclixs00b0f2yf109jc369039n1vf0l5m57d";
> +    hash = "sha256-rIb6tQimwrUj+623IU5zDyKNWsNYYBElLQClOsP+5Dc=";
>      fetchSubmodules = true;

Do we replace all submodules? If so we should drop this.
