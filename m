From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Tue, 25 Oct 2022 23:14:41 +0000
Message-ID: <178901.rc1005050213@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.24d624f6feb9@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.24d624f6feb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r1005050213
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpype/default.nix b/pkgs/applications/graphics/vpype/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    cachetools click multiprocess numpy pnoise shapely scipy setuptools
> +    svgelements svgwrite tomli asteval
> +
> +    matplotlib glcontext moderngl pillow pyside2
> +
> +    poetry-core

`poetry-core` should maybe be passed in `nativeBuildInputs` as it is only required at build time?
