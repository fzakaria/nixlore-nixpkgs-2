From: "shiryel" <shiryel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.3.1
Date: Thu, 17 Feb 2022 03:27:10 +0000
Message-ID: <160040.rc808645106@nixpkgs.nixlore.dev>
In-Reply-To: <160040.rc807461185@nixpkgs.nixlore.dev>
References: <160040@nixpkgs.nixlore.dev> <160040.rc807461185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160040#discussion_r808645106
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "godot-gdscript-toolkit";
> +    rev = version;
> +    sha256 = "13nnpwy550jf5qnm9ixpxl1bwfnhhbiys8vqfd25g3aim4bm3gnn";
> +  };
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # Tests cannot be run because they need network to install additional dependencies using pip and tox

Yes, then they tried to download a lot of other dependencies to run the tests and failed
