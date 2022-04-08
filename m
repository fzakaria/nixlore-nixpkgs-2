From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: Rename `symfony-cli` in `symfony`.
Date: Fri, 08 Apr 2022 13:21:32 +0000
Message-ID: <167837.rc846105743@nixpkgs.nixlore.dev>
In-Reply-To: <167837.rc845957809@nixpkgs.nixlore.dev>
References: <167837@nixpkgs.nixlore.dev> <167837.rc845957809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167837#discussion_r846105743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -12,6 +12,12 @@ buildGoModule rec {
>      sha256 = "sha256-xYNq5hnkk6OIsnDHhN/vh1LNuP7isTNgtTY2WUwC8x4=";
>    };
>  
> +  postInstall = ''
> +    runHook preInstall

They are only required in installPhase and similar.
