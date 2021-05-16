From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Sun, 16 May 2021 23:22:05 +0000
Message-ID: <123259.rc633153475@nixpkgs.nixlore.dev>
In-Reply-To: <123259.rc633112933@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.rc633112933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633153475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, qtsvg
> +, libGLU
> +, zlib
> +}:
> +
> +mkDerivation rec {
> +  pname = "organicmaps";
> +  version = "2021-05-15";

> Is there a pre/suffix for prereleases?

No, the docs are incorrect here.
