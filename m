From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 13:49:05 +0000
Message-ID: <216245.rc1111983291@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111983291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/sources.nix b/pkgs/applications/system/howdy/sources.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "boltgolt";
> +    repo = "howdy";
> +    rev = "1c5dab4e1c15a8da4464ff2433e383de53d56009";
> +    hash = "sha256-/E50j5JrVz+kCB3sAb3qdyL3QMInQ4Bxhwh6DPTf7kE=";
> +  };
> +
> +  pythonInUse = python3.withPackages (p: [ p.face_recognition (p.opencv4.override { enableGtk3 = true; }) ]);

same here
