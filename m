From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Sun, 10 Jan 2021 12:43:36 +0000
Message-ID: <107182.rc554562115@nixpkgs.nixlore.dev>
In-Reply-To: <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.patch.28f68fd831ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r554562115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/default.nix b/pkgs/development/libraries/bashup-events/default.nix
> @@ -0,0 +1,6 @@
> +{ callPackage }:
> +
> +{
> +  bashup-events32 = callPackage ./3.2.nix { };

and this file can be removed with this.
