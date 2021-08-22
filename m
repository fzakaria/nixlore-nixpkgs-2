From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sage: 9.3 -> 9.4
Date: Sun, 22 Aug 2021 17:18:55 +0000
Message-ID: <130396.rc693531587@nixpkgs.nixlore.dev>
In-Reply-To: <130396.rc693508122@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev> <130396.rc693508122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396#discussion_r693531587
X-GitHub-Login: collares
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

OK, added. But, to be clear, the package does have a test suite comprised of 35 tests, and the default `setuptoolsCheckPhase` causes those tests to be executed.
