From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.steam-library: init at 0.8.0
Date: Fri, 06 Aug 2021 06:33:13 +0000
Message-ID: <132837.rc683982293@nixpkgs.nixlore.dev>
In-Reply-To: <132837.patch.9ad291281098@nixpkgs.nixlore.dev>
References: <132837@nixpkgs.nixlore.dev> <132837.patch.9ad291281098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132837#discussion_r683982293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/steam-library/default.nix b/pkgs/applications/video/kodi-packages/steam-library/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    requests-cache
> +    routing
> +  ];
> +

Is this missing passthru?
