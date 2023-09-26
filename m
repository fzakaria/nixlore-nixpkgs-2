From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:22:42 +0000
Message-ID: <254813.rc1337556158@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337556158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
> @@ -0,0 +1,36 @@
> [...]
> +        gawk
> +        rosenpass
> +        wireguard-tools
> +      ];
> +    in
> +    ''
> +      install -D $src/rp $out/bin/rp
> +      install -D $src/doc/rp.1 $out/share/man/man1/rp.1

```suggestion
      installManPage $src/doc/rp.1
```
