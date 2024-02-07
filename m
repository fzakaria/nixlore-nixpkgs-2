From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] durdraw: init at 0.20.2, ansilove: init at 4.2.0, libansilove: init at 1.4.1
Date: Wed, 07 Feb 2024 07:31:25 +0000
Message-ID: <235730.rc1481003831@nixpkgs.nixlore.dev>
In-Reply-To: <235730.patch.d2b3097fadd4@nixpkgs.nixlore.dev>
References: <235730@nixpkgs.nixlore.dev> <235730.patch.d2b3097fadd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235730#discussion_r1481003831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/durdraw/default.nix b/pkgs/applications/graphics/durdraw/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cmang";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-J5kDnK0Fp2E/7aaBRB1kuew9g2uSdRQ84k0WFWco9SE=";
> +  };
> +
> +  propagatedBuildInputs = [ ansilove ] ++ (with python3Packages; [ pillow ]);

Why is ansilove propagated?
