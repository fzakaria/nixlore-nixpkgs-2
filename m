From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Tue, 30 Nov 2021 16:16:32 +0000
Message-ID: <148026.rc759441218@nixpkgs.nixlore.dev>
In-Reply-To: <148026@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r759441218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/athens/beta.nix b/pkgs/applications/misc/athens/beta.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +let
> +  pname = "athens";
> +  version = "2.0.0-beta.3";
> +  name = "Athens-${version}";

That is no longer really required since all the app image tools now understand pname+version, too.
