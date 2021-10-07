From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjaylink: Init at 0.2.0
Date: Thu, 07 Oct 2021 21:59:48 +0000
Message-ID: <140901.rc724563038@nixpkgs.nixlore.dev>
In-Reply-To: <140901.patch.d66a5122227d@nixpkgs.nixlore.dev>
References: <140901@nixpkgs.nixlore.dev> <140901.patch.d66a5122227d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140901#discussion_r724563038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjaylink/default.nix b/pkgs/development/libraries/libjaylink/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  patchPhase = ''
> +    patchShebangs autogen.sh
> +  '';
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';

Not required when using autoreconfHook.
