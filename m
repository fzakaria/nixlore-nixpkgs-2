From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 13:23:09 +0000
Message-ID: <224144.rc1155110925@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1155105692@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1155105692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155110925
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, pygraphviz
> +, shapely
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "visions";
> +  # latest release (Dec 2021) requires barely used 1.8GB `tangled-up-in-unicode` packae
> +  version = "unstable-2022-09-30";

Good catch, thanks.
