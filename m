From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 16:00:46 +0000
Message-ID: <242681.rc1259950959@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259287496@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259287496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259950959
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    (fetchgit {
> +      url = "https://github.com/GeopJr/libadwaita.cr";
> +      name = "libadwaita";
> +      hash = "sha256-3F1UrApfTQn4kl64PtuQJW/V5XzfToYPqRqT60E2XyY=";
> +    })
> +    (fetchgit {
> +      url = "https://github.com/hugopl/harfbuzz.cr";
> +      name = "harfbuzz";

Removed in https://github.com/NixOS/nixpkgs/pull/242681/commits/1de87e0e063a584308d57a83df37c752e7968fcb
