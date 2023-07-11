From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 15:58:48 +0000
Message-ID: <242681.rc1259948747@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259287965@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259287965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259948747
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      name = "pango";
> +      hash = "sha256-TveI7FbFWd4lzV1xUNhs7Iprv36lh/53pX55EWHGgzY=";
> +    })
> +    (fetchFromGitHub {
> +      owner = "GeopJr";
> +      repo = "gettext.cr";
> +      rev = "refs/tags/v1.0.0";
> +      name = "gettext";

Removed in https://github.com/NixOS/nixpkgs/pull/242681/commits/1de87e0e063a584308d57a83df37c752e7968fcb
