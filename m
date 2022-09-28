From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Wed, 28 Sep 2022 17:03:15 +0000
Message-ID: <189028.rc982661123@nixpkgs.nixlore.dev>
In-Reply-To: <189028.patch.134802862ffa@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev> <189028.patch.134802862ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#discussion_r982661123
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-ml-py/default.nix b/pkgs/development/python-modules/nvidia-ml-py/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    extension = "tar.gz";
> +    hash = "sha256-iNLQu9c8Q3B+FXMObRTtxqE3B/siJIlIlCH6T0rX+sY=";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [ ];
> +

if they're not being used, just remove
```suggestion
```
