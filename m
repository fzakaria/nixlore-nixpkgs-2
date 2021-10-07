From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma-engines: add support for darwin
Date: Thu, 07 Oct 2021 20:12:24 +0000
Message-ID: <140855.rc724498923@nixpkgs.nixlore.dev>
In-Reply-To: <140855.patch.d08986bdaf44@nixpkgs.nixlore.dev>
References: <140855@nixpkgs.nixlore.dev> <140855.patch.d08986bdaf44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140855#discussion_r724498923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -1,5 +1,6 @@
>  { fetchFromGitHub
>  , lib
> +, Security

This needs an inherit in top-level.
