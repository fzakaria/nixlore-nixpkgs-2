From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam: init at 8.5
Date: Sat, 29 Aug 2020 20:44:13 +0000
Message-ID: <95734.rc479688475@nixpkgs.nixlore.dev>
In-Reply-To: <95734.rc479662467@nixpkgs.nixlore.dev>
References: <95734@nixpkgs.nixlore.dev> <95734.rc479662467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95734#discussion_r479688475
X-GitHub-Login: trepetti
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

Yup, will do. Will submit a PR upstream to fix these issues a long with the request for an 8.5.1 tag.
