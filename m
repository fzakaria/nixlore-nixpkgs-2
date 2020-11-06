From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Fri, 06 Nov 2020 22:52:37 +0000
Message-ID: <103037.rc519044510@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024135@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519044510
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,43 @@
> [...]
> -  src = fetchurl {
> -    url = "https://protonmail.com/download/protonmail-bridge_${version}_amd64.deb";
> -    sha256 = "032ggk9fvd19fbsqkzwzwh0hpyg8gpkrin71di7zsx6ias5innw1";
> +  src = fetchFromGitHub {
> +    owner = "ProtonMail";
> +    repo = "proton-bridge";
> +    rev = "br-${version}";
> +    sha256 = "sha256-J7m1JcLrjUw0PIMoRWDXH1hax97/C7zq6Rj2o/SAaYw=";

On my side both works, and [some derivations](https://github.com/NixOS/nixpkgs/search?q=sha256-&type=code) use the same format as the one I'm using so I don't know which one is preferred.
