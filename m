From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Fri, 21 Jul 2023 11:15:24 +0000
Message-ID: <244647.rc1270560112@nixpkgs.nixlore.dev>
In-Reply-To: <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.patch.5ede8feb5c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1270560112
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +, libadwaita
> +, python3Packages
> +, python3
> +, wrapGAppsHook4
> +, fetchPypi
> +}:
> +let
> +  pyglm = python3Packages.buildPythonPackage rec {

Why is pyglm defined inside the plots expression instead of separately as its own package?
