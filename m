From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geometric: init at 0.9.7.2
Date: Wed, 02 Feb 2022 15:52:45 +0000
Message-ID: <157841.rc797752752@nixpkgs.nixlore.dev>
In-Reply-To: <157841.rc797700421@nixpkgs.nixlore.dev>
References: <157841@nixpkgs.nixlore.dev> <157841.rc797700421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157841#discussion_r797752752
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geometric/default.nix b/pkgs/development/python-modules/geometric/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    networkx
> +    numpy
> +    scipy
> +    six
> +    pytest-cov

No it is not needed.
