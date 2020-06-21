From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: fix build and update from 1.0.5 -> 1.0.9
Date: Sun, 21 Jun 2020 15:08:59 +0000
Message-ID: <91222.rc443228815@nixpkgs.nixlore.dev>
In-Reply-To: <91222.patch.61ff2f763ee9@nixpkgs.nixlore.dev>
References: <91222@nixpkgs.nixlore.dev> <91222.patch.61ff2f763ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91222#discussion_r443228815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -30,22 +30,34 @@
> [...]
> +    version = "20.0.1";
> +    src= fetchPypi {
> +      inherit (old) pname;
> +      inherit version;
> +      sha256 = "138dbl7931i3gxm1fvvw5b7x5nnrbyg5h9ayvh5x6s8215zzlfwn";
> +    };
> +  });
> +

this is highly discouraged please try to remove
