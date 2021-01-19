From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Tue, 19 Jan 2021 23:03:22 +0000
Message-ID: <91123.rc560557968@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc559823349@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc559823349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r560557968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "3.12.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
> +    sha256 = "178lasa6ahwg2s2hamm13yysg42qm13v6a9pgs6nm66np93nskc7";
> +  };
> +
> +  phases = "installPhase";

I am not that great with remembering the exact names. The right name is dontUnpack, dontInstall and doCheck for Python. I would suggest to ripgrep a bit through the source and you will find good examples.
