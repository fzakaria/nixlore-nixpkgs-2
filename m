From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.living_hinge: init at unstable-2020-01-21
Date: Thu, 29 Sep 2022 06:58:44 +0000
Message-ID: <193431.rc983136033@nixpkgs.nixlore.dev>
In-Reply-To: <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
References: <193431@nixpkgs.nixlore.dev> <193431.patch.04836fa52f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193431#discussion_r983136033
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -8,6 +8,38 @@
> [...]
> +      repo = "Inkscape_LivingHinge";
> +      rev = "67df66c14130dfc831a3ce5c53d8d3b59427858b";
> +      sha256 = "sha256-rmq3QUqS0iZRWPqe5j/nsDOCE1ZokzT76ZWIVq1YIH0=";
> +    };
> +
> +    preferLocalBuild = true;
> +
> +    installPhase = ''

Might be nice to share this between `living_hinge` and `hexmap` (maybe make a parameterized inkscape extension derivation for extensions that follow this structure?), but that is not urgent
