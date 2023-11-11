From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mne-python: 1.3.1 -> 1.5.1
Date: Sat, 11 Nov 2023 04:44:27 +0000
Message-ID: <258422.rc1390126973@nixpkgs.nixlore.dev>
In-Reply-To: <258422.patch.0ba486ccbd80@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev> <258422.patch.0ba486ccbd80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422#discussion_r1390126973
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5io/default.nix b/pkgs/development/python-modules/h5io/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  format = "setuptools";
> +
> +  disable = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "h5io";
> +    repo = "h5io";
> +    rev = "h5io-${version}";

consider "refs/tags/h5io-${version}" here
