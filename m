From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: init at 1.1.1
Date: Wed, 13 Oct 2021 16:48:40 +0000
Message-ID: <141520.rc728260091@nixpkgs.nixlore.dev>
In-Reply-To: <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
References: <141520@nixpkgs.nixlore.dev> <141520.patch.8983acace05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141520#discussion_r728260091
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versionfinder/default.nix b/pkgs/development/python-modules/versionfinder/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    sha256 = "16mvjwyhmw39l8by69dgr9b9jnl7yav36523lkh7w7pwd529pbb9";
> +  };
> +
> +  propagatedBuildInputs = [
> +    GitPython
> +    backoff
> +    pytest

is pytest really used by the package? if it's just for the check phase, it should be in checkInputs
