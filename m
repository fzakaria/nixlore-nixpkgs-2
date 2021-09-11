From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Sat, 11 Sep 2021 20:26:09 +0000
Message-ID: <136794.rc706667898@nixpkgs.nixlore.dev>
In-Reply-To: <136794.patch.342966e0d339@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev> <136794.patch.342966e0d339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#discussion_r706667898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      pname
> +      version
> +      common-updater-scripts
> +      genericUpdater
> +      writers
> +      jq
> +      yarn
> +      yarn2nix;

All of this is not required.
