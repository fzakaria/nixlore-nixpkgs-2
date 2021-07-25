From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sage: 9.3 -> 9.4
Date: Sun, 25 Jul 2021 07:24:51 +0000
Message-ID: <130396.rc676099329@nixpkgs.nixlore.dev>
In-Reply-To: <130396@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396#discussion_r676099329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/memory_allocator/default.nix b/pkgs/development/python-modules/memory_allocator/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-UUcR71e3eAQIQpmWM+AVQxVtgHvrNjaIlHo5pURUln0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cython
> +  ];
> +

checkInputs and pythonImportsCheck missing.
