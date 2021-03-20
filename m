From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xedit: init at 1.2.2
Date: Sat, 20 Mar 2021 23:42:43 +0000
Message-ID: <116778.rc598192151@nixpkgs.nixlore.dev>
In-Reply-To: <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
References: <116778@nixpkgs.nixlore.dev> <116778.patch.c236b3c14ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116778#discussion_r598192151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xedit/default.nix b/pkgs/applications/editors/xedit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "xorg/app";
> +    domain = "gitlab.freedesktop.org";
> +    repo = "xedit";
> +    rev = "${pname}-${version}";
> +    sha256 = "0b5ic13aasv6zh20v2k7zyxsqbnsxfq5rs3w8nwzl1gklmgrjxa3";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config utilmacros breakpointHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config utilmacros ];
```
