From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotktrix: init at 0.1.1
Date: Wed, 23 Mar 2022 02:20:10 +0000
Message-ID: <162571.rc832780879@nixpkgs.nixlore.dev>
In-Reply-To: <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
References: <162571@nixpkgs.nixlore.dev> <162571.patch.fbd9d49ba5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162571#discussion_r832780879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gotktrix/default.nix b/pkgs/applications/networking/instant-messengers/gotktrix/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    glib
> +    gobject-introspection
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Checking requires a working display
> +  doCheck = false;

```suggestion
  doCheck = false;

```
