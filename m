From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wiki-js: init at 2.5.191
Date: Thu, 25 Mar 2021 12:49:25 +0000
Message-ID: <116738.rc601454857@nixpkgs.nixlore.dev>
In-Reply-To: <116738.patch.47cc45ad77ed@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev> <116738.patch.47cc45ad77ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738#discussion_r601454857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Requarks/wiki/releases/download/${version}/${pname}.tar.gz";
> +    sha256 = "sha256-lEHelZTFZxcds7t3TCMcd9b3rKdml54A0/V7gcQIyPA=";
> +  };
> +
> +  buildCommand = ''
> +    mkdir $out
> +    tar xzvf $src -C $out

Would it be easier to use fetchzip here?
