From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapanel: init at 1.1.0
Date: Mon, 07 Mar 2022 13:40:27 +0000
Message-ID: <157911.rc820712177@nixpkgs.nixlore.dev>
In-Reply-To: <157911.patch.34904d745e54@nixpkgs.nixlore.dev>
References: <157911@nixpkgs.nixlore.dev> <157911.patch.34904d745e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157911#discussion_r820712177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wapanel/default.nix b/pkgs/applications/misc/wapanel/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "Firstbober";
> +    repo = "wapanel";
> +    rev = version;
> +    hash = "sha256-sqVH/XXFIEdB3b19eHj0gqN/hjEltxKisT/UAdMmmXA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Change to `true` once ToruNiina/toml11 is packaged

https://github.com/ToruNiina/toml11 seems to be straight forward to package and just cmake should already do it. Or did you run into problems?
