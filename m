From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 10:38:07 +0000
Message-ID: <109565.rc559143923@nixpkgs.nixlore.dev>
In-Reply-To: <109565.rc559097001@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.rc559097001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559143923
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1vbaf4vrxahylyp8zrlw5dx1d2faajp926c3pl5i1wlkp1yll62b";
> +  };
> +
> +  # No tests included.
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ sphinx  livereload ];

Repo seems to have changed, see https://github.com/NixOS/nixpkgs/pull/109565/#discussion_r559096349

Updated in 4aaae200651ceb9d58c6881d6d8663528c0b20f8
