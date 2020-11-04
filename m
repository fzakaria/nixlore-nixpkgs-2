From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Wed, 04 Nov 2020 17:35:33 +0000
Message-ID: <99663.rc517515993@nixpkgs.nixlore.dev>
In-Reply-To: <99663.rc517255141@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.rc517255141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r517515993
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "sublime-music";
> -  version = "0.11.7";
> +  version = "0.11.10";
>  
> -  src = python3Packages.fetchPypi {
> -    inherit pname version;
> -    sha256 = "1x6b02gw46gp6qcgv67j7k3gr1dpfczbyma6dxanag8pnpqrj8qi";
> +  src = fetchurl {

Good callout. Changed to use that.
