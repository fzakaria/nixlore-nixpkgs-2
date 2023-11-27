From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miru: init at 4.5.10
Date: Mon, 27 Nov 2023 16:11:42 +0000
Message-ID: <172872.rc1406406253@nixpkgs.nixlore.dev>
In-Reply-To: <172872.patch.a5949fddbae5@nixpkgs.nixlore.dev>
References: <172872@nixpkgs.nixlore.dev> <172872.patch.a5949fddbae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172872#discussion_r1406406253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, fetchurl
> +, appimageTools
> +}:
> +
> +appimageTools.wrapType2 rec {
> +  pname = "miru";
> +  version = "4.5.5";
> +  name = "${pname}-${version}";

We no longer need to generate a name variable since all tools accept pname version.
