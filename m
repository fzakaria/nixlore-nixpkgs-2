From: "Etjean" <Etjean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Mon, 21 Feb 2022 08:44:15 +0000
Message-ID: <160155.rc810891101@nixpkgs.nixlore.dev>
In-Reply-To: <160155.rc810286578@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.rc810286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r810891101
X-GitHub-Login: Etjean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aesara/default.nix b/pkgs/development/python-modules/aesara/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    numba
> +    numba-scipy
> +    libgpuarray
> +    sympy
> +    cython
> +  ];
> +
> +  # Test failing with: `collect2: error: ld returned 1 exit status`

Yes, I included the full log as a comment in the PR
