From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octoprint: 1.4.2 -> 1.5.1
Date: Fri, 04 Dec 2020 22:40:40 +0000
Message-ID: <105913.rc536426286@nixpkgs.nixlore.dev>
In-Reply-To: <105913.patch.d0e31655f99c@nixpkgs.nixlore.dev>
References: <105913@nixpkgs.nixlore.dev> <105913.patch.d0e31655f99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105913#discussion_r536426286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sgmllib3k/default.nix b/pkgs/development/python-modules/sgmllib3k/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1s8jm3dgqabgf8x96931scji679qkhvczlv3qld4qxpsicfgns3q";
> +  };
> +
> +  # N.B. Tests are completely broken. The package doesn't even ship with the

Did you try the link from the upstream repo?
