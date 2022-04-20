From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-goodies: init at 0.87
Date: Wed, 20 Apr 2022 18:08:44 +0000
Message-ID: <169117.rc854419219@nixpkgs.nixlore.dev>
In-Reply-To: <169117.rc852478019@nixpkgs.nixlore.dev>
References: <169117@nixpkgs.nixlore.dev> <169117.rc852478019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169117#discussion_r854419219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/debian-goodies/default.nix b/pkgs/applications/misc/debian-goodies/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    perl
> +    python3
> +  ];
> +
> +  installPhase = ''

They are not just decorations and they are most important with complex build systems which is not used here.
