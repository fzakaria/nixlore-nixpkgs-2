From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 15:16:05 +0000
Message-ID: <101034.rc507836051@nixpkgs.nixlore.dev>
In-Reply-To: <101034.patch.91358d4c50d8@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.patch.91358d4c50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507836051
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +, fetchFromGitHub
> +, lzma
> +, qt5
> +, wrapQtAppsHook
> +, miniupnpc_2
> +, swftools
> +, pythonPackages
> +, python

I would import one or the other, but not both.

you can do `python.pkgs` to get the packageset
or do `pythonPackages.python` to get the interpreter
