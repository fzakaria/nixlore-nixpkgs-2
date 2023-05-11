From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Thu, 11 May 2023 14:24:20 +0000
Message-ID: <227059.rc1191251348@nixpkgs.nixlore.dev>
In-Reply-To: <227059.patch.018192cda203@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev> <227059.patch.018192cda203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#discussion_r1191251348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    patches = [ ./package-lock.patch ];
> +    npmFlags = [ "--legacy-peer-deps" ];
> +    npmDepsHash = "sha256-vURi36ebdJQofhBlElIH5m6T1b8tsVGAzXCiDYUcSww=";
> +    installPhase = ''
> +      cp -r build $out
> +    '';
> +    meta = {
> +      license = lib.licenses.agpl3;

We should re-use the meta from below
