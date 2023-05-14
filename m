From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.routeros-api: init at 0.17.0
Date: Sun, 14 May 2023 20:06:04 +0000
Message-ID: <231701.rc1193202047@nixpkgs.nixlore.dev>
In-Reply-To: <231701.patch.b8ea3f17c803@nixpkgs.nixlore.dev>
References: <231701@nixpkgs.nixlore.dev> <231701.patch.b8ea3f17c803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231701#discussion_r1193202047
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/routeros-api/default.nix b/pkgs/development/python-modules/routeros-api/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tox
> +  ];
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  meta = with lib; {
> +    description = "Python API to RouterBoard devices produced by MikroTik.";
> +

I would also remove this line.
```suggestion
```
