From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:25:59 +0000
Message-ID: <146430.rc752466949@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.836ba699decf@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.836ba699decf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752466949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-X2p6KQnEB6ZHdCHGFVEoEMiI+0R2vfGqel+jFKTcx74=";
> +  };
> +
> +  patches = [
> +    # Fix the environment for spawned process
> +    # https://github.com/mozilla/glean/pull/1542
> +    ./pr-1542.patch

Can we fetch the patch using fetchpatch instead?
