From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 23:38:30 +0000
Message-ID: <189635.rc962212768@nixpkgs.nixlore.dev>
In-Reply-To: <189635.rc962209878@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.rc962209878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962212768
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/dolibarr/default.nix b/pkgs/servers/web-apps/dolibarr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "dolibarr";
> +    rev = version;
> +    sha256 = "sha256-HMOYj93ZvqM0FQjt313yuGj/r9ELqQlnNkg/CxrBjRM=";
> +  };
> +
> +  dontBuild = true;
> +
> +  postPatch = ''

Heh :-)
Seems like the machinery for reseating all the paths with the state directory parameter, but I'm not certain for the last two substituteInPlace.
