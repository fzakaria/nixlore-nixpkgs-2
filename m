From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Fri, 26 Feb 2021 09:53:39 +0000
Message-ID: <114437.rc583516577@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583514198@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583514198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r583516577
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/juno/default.nix b/pkgs/data/themes/juno/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno-ocean.tar.xz";
> +      sha256 = "0m2wgmcn12dfq5badzlpzjc8792ba9hi32c79vfvqawdn1q3hrdx";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno-palenight.tar.xz";
> +      sha256 = "1hn2l0m76x61ixjd253hi7czm65asdjdhqvvlv7idbccc40pvrak";
> +    })
> +  ];

Some formatting changes from `nixfmt`. Maybe it made it worse :thinking:
