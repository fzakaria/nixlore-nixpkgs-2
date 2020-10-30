From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versus: init at 1.0
Date: Fri, 30 Oct 2020 13:06:20 +0000
Message-ID: <102147.rc515082366@nixpkgs.nixlore.dev>
In-Reply-To: <102147.patch.7a09bb523ba6@nixpkgs.nixlore.dev>
References: <102147@nixpkgs.nixlore.dev> <102147.patch.7a09bb523ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102147#discussion_r515082366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/versus/default.nix b/pkgs/applications/networking/versus/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Is this a go module? If yes we could use buildGoModule and avoid the deps.nix.
