From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Mon, 31 May 2021 07:05:32 +0000
Message-ID: <124999.c851249059@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-851249059
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @guibou Would you be willing to add yourself as a maintainer for our GHC packages? It'd be great to have more people taking care of the GHC derivations.

Yes, of course.

Should I had myself to all the `maintainers` list in the `pkgs/developement/compilers/ghc` directory?

```
8.10.2-binary.nix:    maintainers = with lib.maintainers; [ lostnet ];
8.10.4.nix:    maintainers = with lib.maintainers; [ marcweber andres peti ];
8.8.4.nix:    maintainers = with lib.maintainers; [ marcweber andres peti ];
9.0.1.nix:    maintainers = with lib.maintainers; [ marcweber andres peti ];
9.2.1.nix:    maintainers = with lib.maintainers; [ marcweber andres peti ];
head.nix:    maintainers = with lib.maintainers; [ marcweber andres peti ];
```

It is not coherent. the `8.6.5-binary` misses the `maintainers`, and the `8.10.2-binary` only have `lostnet`.

I've added myself to all the lists. Please tell me if that's what you were expecting.
