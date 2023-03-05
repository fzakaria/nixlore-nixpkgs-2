From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revolt-desktop: init at 1.0.6
Date: Sun, 05 Mar 2023 13:25:34 +0000
Message-ID: <217352.rc1125666506@nixpkgs.nixlore.dev>
In-Reply-To: <217352.patch.e73d79f3be51@nixpkgs.nixlore.dev>
References: <217352@nixpkgs.nixlore.dev> <217352.patch.e73d79f3be51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217352#discussion_r1125666506
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/revolt-desktop/default.nix b/pkgs/applications/networking/instant-messengers/revolt-desktop/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/{applications,${pname}}

Don't parameterize `pname`.
