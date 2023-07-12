From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Wed, 12 Jul 2023 08:50:49 +0000
Message-ID: <234486.rc1260838686@nixpkgs.nixlore.dev>
In-Reply-To: <234486.rc1259888515@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.rc1259888515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1260838686
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gobject-introspection
> +    meson
> +    ninja
> +    wrapGAppsHook4
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;

Does it have --help with the version number?
