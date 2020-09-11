From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: init at unstable-2020-09-10
Date: Fri, 11 Sep 2020 17:00:09 +0000
Message-ID: <97700.rc487173112@nixpkgs.nixlore.dev>
In-Reply-To: <97700.rc487123454@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev> <97700.rc487123454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700#discussion_r487173112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage rec {
> +  pname = "cod";
> +  version = "unstable-2020-09-10";

not sure if we want to take it. 0.0.0 is a weird version number.
