From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Thu, 23 Nov 2023 15:57:50 +0000
Message-ID: <249947.rc1403556292@nixpkgs.nixlore.dev>
In-Reply-To: <249947.patch.25fdcb4af94c@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev> <249947.patch.25fdcb4af94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#discussion_r1403556292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -34,12 +35,19 @@ stdenv.mkDerivation {
> [...]
> +      name = "olive-editor-openimageio-2.3-compat.patch";
> +      url = "https://github.com/olive-editor/olive/commit/311eeb72944f93f873d1cd1784ee2bf423e1e7c2.patch";
> +      hash = "sha256-lswWn4DbXGH1qPvPla0jSgUJQXuqU7LQGHIPoXAE8ag=";
> +    })
> +  ];
> +
>    # https://github.com/olive-editor/olive/issues/2200
> -  patchPhase = ''

that's good 👍🏼 we should never overwrite patchPhase
