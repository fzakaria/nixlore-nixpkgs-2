From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.versionfinder: init at 1.1.1
Date: Thu, 14 Oct 2021 04:28:25 +0000
Message-ID: <141520.rc728625647@nixpkgs.nixlore.dev>
In-Reply-To: <141520.rc728260091@nixpkgs.nixlore.dev>
References: <141520@nixpkgs.nixlore.dev> <141520.rc728260091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141520#discussion_r728625647
X-GitHub-Login: zakame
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

Thanks, moved to `checkInputs` :muscle:
