From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 15:59:00 +0000
Message-ID: <242681.rc1259948969@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259287900@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259287900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259948969
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      name = "gio";
> +      hash = "sha256-qMHPlwaQIoDVcLfTT+gDyoCha3WIZotCtJA0YuIqQ24=";
> +    })
> +    (fetchFromGitHub {
> +      owner = "hugopl";
> +      repo = "pango.cr";
> +      rev = "refs/tags/v0.2.0";
> +      name = "pango";

Removed in https://github.com/NixOS/nixpkgs/pull/242681/commits/1de87e0e063a584308d57a83df37c752e7968fcb
