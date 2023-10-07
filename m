From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqids: init at 0.3.0
Date: Sat, 07 Oct 2023 02:00:02 +0000
Message-ID: <257352.rc1349434738@nixpkgs.nixlore.dev>
In-Reply-To: <257352.patch.6d4baca8df69@nixpkgs.nixlore.dev>
References: <257352@nixpkgs.nixlore.dev> <257352.patch.6d4baca8df69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257352#discussion_r1349434738
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqids/default.nix b/pkgs/development/python-modules/sqids/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  doCheck = true;
> +

```suggestion
```
In python modules, `installCheckPhase` is always executed unless `doCheck = false`.
