From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sage: 9.3 -> 9.4
Date: Sun, 22 Aug 2021 14:10:39 +0000
Message-ID: <130396.rc693508122@nixpkgs.nixlore.dev>
In-Reply-To: <130396.patch.1a5be74ddddc@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev> <130396.patch.1a5be74ddddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396#discussion_r693508122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/memory-allocator/default.nix b/pkgs/development/python-modules/memory-allocator/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version;
> +    pname = "memory_allocator";
> +    sha256 = "sha256-UUcR71e3eAQIQpmWM+AVQxVtgHvrNjaIlHo5pURUln0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cython
> +  ];

Missing checkInputs and pythonImportsCheck.
