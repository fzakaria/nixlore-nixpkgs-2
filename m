From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 04 Mar 2024 21:31:57 +0000
Message-ID: <250020.rc1511826291@nixpkgs.nixlore.dev>
In-Reply-To: <250020.rc1510380708@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.rc1510380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1511826291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +      });
> +    };
> +  };
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "conan";
> +  version = "1.63.0";
> +  format = "setuptools";

You want to drop the strict version requirement on requests instead.

Also this is not related to the changed line but a treewide python change that was done in the meantime.
