From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-two-factor-auth: init at 1.15.1
Date: Sun, 16 Apr 2023 00:42:50 +0000
Message-ID: <225770.rc1167673045@nixpkgs.nixlore.dev>
In-Reply-To: <225770.rc1164293958@nixpkgs.nixlore.dev>
References: <225770@nixpkgs.nixlore.dev> <225770.rc1164293958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225770#discussion_r1167673045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-+E6kSD00ChPiRLT2i43dNlVkbvuR1vKkbSZfD1Bf3qc=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "django-phonenumber-field>=1.1.0,<7" "django-phonenumber-field"
> +  '';

thats likely not going to work with the setup.py used here
