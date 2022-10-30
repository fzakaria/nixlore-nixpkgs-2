From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 30 Oct 2022 16:22:02 +0000
Message-ID: <196290.rc1008891077@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc1006137136@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc1006137136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1008891077
X-GitHub-Login: anoadragon453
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

Done in https://github.com/NixOS/nixpkgs/pull/196290/commits/db616b233e38e5456ecae20ceaf4008ca8aadceb.
