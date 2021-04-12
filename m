From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lady-heather: init at 5.0
Date: Mon, 12 Apr 2021 02:03:39 +0000
Message-ID: <119199.rc611286694@nixpkgs.nixlore.dev>
In-Reply-To: <119199.patch.8ebc0a9f396e@nixpkgs.nixlore.dev>
References: <119199@nixpkgs.nixlore.dev> <119199.patch.8ebc0a9f396e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119199#discussion_r611286694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/lady-heather/default.nix b/pkgs/applications/science/electronics/lady-heather/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, xorg
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lady-heather";
> +  version = "5.0";
> +
> +  src = fetchurl {

We can use fetchzip instead and remove unzip from nativeBuildInputs.
