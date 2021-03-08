From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Babel: 2.7.0 -> 2.9.0
Date: Mon, 08 Mar 2021 13:21:20 +0000
Message-ID: <115403.rc589415320@nixpkgs.nixlore.dev>
In-Reply-To: <115403.patch.4a931be54327@nixpkgs.nixlore.dev>
References: <115403@nixpkgs.nixlore.dev> <115403.patch.4a931be54327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115403#discussion_r589415320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Babel/default.nix b/pkgs/development/python-modules/Babel/default.nix
> @@ -2,34 +2,13 @@
> [...]
> -    # Python < 3 because those nix versions do not run in a pseudoterminal,
> -    # which makes Python 2 not set the default encoding to UTF-8, and the
> -    # Babel code crashes when printing a warning in that case.
> -    # See #75676 and https://github.com/python-babel/babel/pull/691.
> -    # It is important to fix this because otherwise Babel is not buildable
> -    # with older nix versions (e.g. on machines used as --builders).
> -    # TODO: Remove at release > 2.8.0.
> -    (fetchpatch {

Please remove fetchpatch from inputs.
