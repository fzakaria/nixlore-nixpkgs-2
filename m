From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Wed, 24 May 2023 09:08:07 +0000
Message-ID: <232467.rc1203749754@nixpkgs.nixlore.dev>
In-Reply-To: <232467.rc1201291067@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.rc1201291067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1203749754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;
> +
> +  # `unzip` is not in the standard environment, so it must be added to
> +  # nativeBuildInputs when the source files are `.zip`

Such a comment would be fitting in a guide or tutorial, not one of over 80k packages. Also the line of code is self explanatory: if the package would be available then we wouldn't need to add it and unzip can only really do one thing.
