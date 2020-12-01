From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyobjloader: init at 1.0.6
Date: Tue, 01 Dec 2020 09:12:19 +0000
Message-ID: <105543.rc533193474@nixpkgs.nixlore.dev>
In-Reply-To: <105543.patch.6f65e5c1ca92@nixpkgs.nixlore.dev>
References: <105543@nixpkgs.nixlore.dev> <105543.patch.6f65e5c1ca92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105543#discussion_r533193474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyobjloader-py/default.nix b/pkgs/development/python-modules/tinyobjloader-py/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  preConfigure = ''
> +    cd python
> +  '';
> +
> +  buildInputs = [ pybind11 ];
> +
> +  # No tests included upstream
> +  doCheck = true;

I think you mean to set this to false.
