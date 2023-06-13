From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 15:57:30 +0000
Message-ID: <231951.rc1228369512@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.042fbb0509ba@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.042fbb0509ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228369512
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9687,6 +9687,14 @@ with pkgs;
> [...]
> +  lanzaboote-stub = callPackage ../tools/system/lanzaboote/stub.nix { };
> +
> +  lanzaboote-tool = callPackage ../tools/system/lanzaboote/tool.nix { };
> +
> +  larynx = callPackage ../tools/audio/larynx { };
> +
> +  larynx-train = with python3Packages; toPythonApplication larynx-train;
> +

Seems like these `larynx` things got rolled in by accident?
