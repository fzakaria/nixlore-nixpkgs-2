From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: init at 1.1.1
Date: Wed, 13 Oct 2021 20:51:15 +0000
Message-ID: <141520.rc728437693@nixpkgs.nixlore.dev>
In-Reply-To: <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
References: <141520@nixpkgs.nixlore.dev> <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141520#discussion_r728437693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versionfinder/default.nix b/pkgs/development/python-modules/versionfinder/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "16mvjwyhmw39l8by69dgr9b9jnl7yav36523lkh7w7pwd529pbb9";
> +  };
> +
> +  propagatedBuildInputs = [
> +    GitPython
> +    backoff
> +    pytest
> +    requests

`requests` also only a [test requirement](https://github.com/jantman/versionfinder/search?q=requests).
