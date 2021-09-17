From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mizani: init at 0.7.3
Date: Fri, 17 Sep 2021 07:08:17 +0000
Message-ID: <137458.rc710806664@nixpkgs.nixlore.dev>
In-Reply-To: <137458.rc706912988@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev> <137458.rc706912988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458#discussion_r710806664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "has2k1";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "04r53dp5jbklv8l9ncgc5wiq0gx25y73h65gmmbbfkxwgsl3w78l";
> +  };
> +
> +  # Patch out the pytest coverage checking.
> +  patchPhase = ''

`patchPhase` will override the patch phase. The `pre*` and `post*` phases are additions and execute before or after the default phases.
