From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 08:45:43 +0000
Message-ID: <123053.rc633063194@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.fb90a9c552fa@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.fb90a9c552fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633063194
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
> @@ -0,0 +1,132 @@
> [...]
> +      a_atopsvc(m, atopsvc)
> +      a_atoprotate(m, atoprotate)
> +      a_atopacct(m, atopacct)
> +      a_netatop(m, netatop)
> +      a_atopgpu(m, atopgpu)
> +      a_atoprc(m, atoprc)
> +
> +    assert_all(defaults, False, True, True, True, False, False, False)

Have you considered `with_subtests` like in `installer.nix` and decided against it, or did you not know about its existence?
