From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: init at 1.1.1
Date: Sun, 17 Oct 2021 06:55:19 +0000
Message-ID: <141520.rc730365284@nixpkgs.nixlore.dev>
In-Reply-To: <141520.rc730291984@nixpkgs.nixlore.dev>
References: <141520@nixpkgs.nixlore.dev> <141520.rc730291984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141520#discussion_r730365284
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versionfinder/default.nix b/pkgs/development/python-modules/versionfinder/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    GitPython
> +    backoff
> +  ];
> +
> +  checkInputs = [
> +    pytest

Right, thanks! :pray:  Wasn't aware of that hook until a bit later - adding that here will also mean adding a `disabledTestPaths` for this package's acceptance tests (as it uses the network.)  Will make a new PR.
