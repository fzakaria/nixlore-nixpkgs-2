From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam: init at 8.5
Date: Sat, 29 Aug 2020 15:52:03 +0000
Message-ID: <95734.rc479662467@nixpkgs.nixlore.dev>
In-Reply-To: <95734.patch.10e5003d200f@nixpkgs.nixlore.dev>
References: <95734@nixpkgs.nixlore.dev> <95734.patch.10e5003d200f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95734#discussion_r479662467
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    shapely
> +    simplejson
> +    six
> +    svg-path
> +  ];
> +
> +  patches = [
> +    ./fix_setup_manifest_version_and_missing_resources.patch

it looks like parts of this patch could go upstream. Would you mind filing a PR?
It is ok to fetch the PR with fetchpatch to avoid duplicating work.
