From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Wed, 24 Nov 2021 23:07:50 +0000
Message-ID: <146430.rc756472215@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc753316225@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc753316225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r756472215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, glean-sdk
> +, python-hglib
> +, sentry-sdk
> +, setuptools
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "MozPhab";

> That's a little unfortunate. Is this a convention in NixOS packaging, or somewhere more general?

Thats for pythonPackages but it won't hurt to do for other packages.

> Clearly, it's not a technical limitation, since the current PR works without warnings or errors.

No it isn't one but not every code smell throws warnings left and right and hard errors usually  only happen when something is severely broken.
