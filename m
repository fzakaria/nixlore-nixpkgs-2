From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsfs: init at 0.7.1
Date: Mon, 02 Nov 2020 15:27:37 +0000
Message-ID: <102473.rc516050244@nixpkgs.nixlore.dev>
In-Reply-To: <102473.patch.04b394a20c29@nixpkgs.nixlore.dev>
References: <102473@nixpkgs.nixlore.dev> <102473.patch.04b394a20c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102473#discussion_r516050244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    inherit pname version;
> +    sha256 = "03658dfbf1a734d987aab3631e0a342b3d7e24a24998b4d8d2491fdd21053720";
> +  };
> +
> +  # tests are accessing the network
> +  doCheck = false;
> +  pythonImportsCheck = [
> +    "fsspec"

Only list the modules added by this package.
