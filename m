From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nufraw: init at 0.43-3
Date: Thu, 07 Jan 2021 00:38:38 +0000
Message-ID: <108626.rc553043068@nixpkgs.nixlore.dev>
In-Reply-To: <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
References: <108626@nixpkgs.nixlore.dev> <108626.patch.e02bf0737b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108626#discussion_r553043068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/nufraw/nufraw-${version}.tar.gz";
> +    sha256 = "0b63qvw9r8kaqw36bk3a9zwxc41h8fr6498indkw4glrj0awqz9c";
> +  };
> +
> +  outputs = [ "out" ];
> +
> +  nativeBuildInputs = [ autoconf automake autoreconfHook gettext perl pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook gettext perl pkg-config ];
```
