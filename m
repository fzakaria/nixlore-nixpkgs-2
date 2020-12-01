From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyobjloader: init at 1.0.6
Date: Tue, 01 Dec 2020 12:51:08 +0000
Message-ID: <105543.rc533384054@nixpkgs.nixlore.dev>
In-Reply-To: <105543.rc533193474@nixpkgs.nixlore.dev>
References: <105543@nixpkgs.nixlore.dev> <105543.rc533193474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105543#discussion_r533384054
X-GitHub-Login: IvarWithoutBones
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

I do, thank you!
