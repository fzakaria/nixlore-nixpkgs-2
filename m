From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: init at 1.1.1
Date: Sat, 16 Oct 2021 17:42:27 +0000
Message-ID: <141520.rc730291984@nixpkgs.nixlore.dev>
In-Reply-To: <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
References: <141520@nixpkgs.nixlore.dev> <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141520#discussion_r730291984
X-GitHub-Login: SuperSandro2000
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

Why is this not pytestCheckHook?
