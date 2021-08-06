From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.steam-library: init at 0.8.0
Date: Fri, 06 Aug 2021 11:26:17 +0000
Message-ID: <132837.rc684160650@nixpkgs.nixlore.dev>
In-Reply-To: <132837.rc683982293@nixpkgs.nixlore.dev>
References: <132837@nixpkgs.nixlore.dev> <132837.rc683982293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132837#discussion_r684160650
X-GitHub-Login: aanderse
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

Not this one. It doesn't provide a library, so no `pythonPath`, and it doesn't need a special `updateScript` because the software just follows simple releases on `github` only.
