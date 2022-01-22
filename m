From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sat, 22 Jan 2022 19:22:13 +0000
Message-ID: <151919.rc790176413@nixpkgs.nixlore.dev>
In-Reply-To: <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790176413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbgx/default.nix b/pkgs/development/libraries/libusbgx/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "linux-usb-gadgets";
> +    repo = "libusbgx";
> +    rev = "060784424609d5a4e3bce8355f788c93f09802a5";
> +    sha256 = "172qh8gva17jr18ldhf9zi960w2bqzmp030w6apxq57c9nv6d8k7";
> +  };
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ libconfig ];
> +  meta = {

```suggestion
  };

  nativeBuildInputs = [ autoreconfHook pkg-config ];

  buildInputs = [ libconfig ];

  meta = {
```
