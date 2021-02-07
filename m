From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 21:02:29 +0000
Message-ID: <112262.rc571695470@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc571691243@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc571691243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571695470
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    setuptools
> +  ];
> +
> +  checkInputs = [ pytest ];
> +
> +  preCheck = ''
> +    export HOME=$PWD
> +    rm test/unit/ufc/finite_element/test_evaluate.py

I have no idea why that is necessary. It was in the original code, and I kept it.
