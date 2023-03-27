From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: init at 0.12.0
Date: Mon, 27 Mar 2023 00:24:31 +0000
Message-ID: <222727.rc1148682527@nixpkgs.nixlore.dev>
In-Reply-To: <222727.rc1148656628@nixpkgs.nixlore.dev>
References: <222727@nixpkgs.nixlore.dev> <222727.rc1148656628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222727#discussion_r1148682527
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    owner = "containers";
> +    repo = "podman-desktop";
> +    rev = "v${self.version}";
> +    sha256 = "sha256-gEjcI+bfETYZB/pHDXRcNxNVDsbwuqQL1E22fMkIJHI=";
> +  };
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${self.src}/yarn.lock";

It's on the negative side.
