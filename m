From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 16:23:44 +0000
Message-ID: <123053.rc633109668@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633063194@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633063194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633109668
X-GitHub-Login: pschyska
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

I didn't really know about it. I was unhappy with the tests anyways, and I've rewritten them just now. Is this any better?
