From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Mon, 05 Apr 2021 15:58:06 +0000
Message-ID: <118588.rc607168606@nixpkgs.nixlore.dev>
In-Reply-To: <118588.rc607151266@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.rc607151266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r607168606
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports_entry-points-selectable/default.nix b/pkgs/development/python-modules/backports_entry-points-selectable/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "f30bcd19c5e2728ac93821d2b6ae0a325597e0ca12324fd91a39fa80e1cd0dd8";
> +  };
> +
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +  ];

Thx.
