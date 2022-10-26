From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Wed, 26 Oct 2022 20:06:31 +0000
Message-ID: <196290.rc1006137136@nixpkgs.nixlore.dev>
In-Reply-To: <196290.patch.0c6d6fab5dff@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.patch.0c6d6fab5dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1006137136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/6.nix b/pkgs/applications/audio/ardour/6.nix
> @@ -0,0 +1,190 @@
> [...]
> +  version = "6.9";
> +
> +  # don't fetch releases from the GitHub mirror, they are broken
> +  src = fetchgit {
> +    url = "git://git.ardour.org/ardour/ardour.git";
> +    rev = version;
> +    sha256 = "0vlcbd70y0an881zv87kc3akmaiz4w7whsy3yaiiqqjww35jg1mm";
> +  };

The fetchFromGitea wrapper should be used here instead.
