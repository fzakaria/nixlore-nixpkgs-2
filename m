From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Wed, 18 Jan 2023 12:35:14 +0000
Message-ID: <205364.rc1073478015@nixpkgs.nixlore.dev>
In-Reply-To: <205364.rc1071603720@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.rc1071603720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1073478015
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;

Quick note that the poetry-dynamic-versioning PR has been merged now. So if you want to reorganize the catppuccin python package to build from source and run tests, you're welcome to use any or all of the above derivation

The upstream tests don't seem to do much, though, so I don't have much of a preference either way
