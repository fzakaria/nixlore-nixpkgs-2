From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatcam: 8.5 -> unstable-2022-02-02
Date: Fri, 18 Aug 2023 12:23:52 +0000
Message-ID: <248004.rc1298389963@nixpkgs.nixlore.dev>
In-Reply-To: <248004.patch.4e6726f97b61@nixpkgs.nixlore.dev>
References: <248004@nixpkgs.nixlore.dev> <248004.patch.4e6726f97b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248004#discussion_r1298389963
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
> @@ -1,83 +1,98 @@
> [...]
> +, numpy
> +, cycler
> +, python-dateutil
> +, kiwisolver
> +, six
> +, setuptools
> +, dill
> +, Rtree

apparently this was renamed to `rtree`
