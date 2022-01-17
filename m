From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: init at 2021-09-29
Date: Mon, 17 Jan 2022 20:43:20 +0000
Message-ID: <148674.rc786280795@nixpkgs.nixlore.dev>
In-Reply-To: <148674.patch.6f05ed537192@nixpkgs.nixlore.dev>
References: <148674@nixpkgs.nixlore.dev> <148674.patch.6f05ed537192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148674#discussion_r786280795
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromSourcehut }:
> +
> +buildGoModule rec {
> +  pname = "alps";
> +  version = "d4c35f3c3157bece8e50fd95f2ee1081be30d7ae";

Version should be 2021-09-29, and the revision moved to the fetcher. Same with the PR title and commit please
