From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 17 Apr 2022 21:28:51 +0000
Message-ID: <161788.rc851805869@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc848761991@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc848761991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r851805869
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "vlinkz";
> +    repo = "calamares-nixos-extensions";
> +    rev = "0.1.1";
> +    sha256 = "3R+a0H8SR1wt9rlVGru2OGyzf6F8GLfPZanNfBCeJ1A=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,share}/calamares

I'll look into adding cmake again down the line, but for now I think this should be fine
