From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 21 Jul 2021 08:23:57 +0000
Message-ID: <130105.rc673764817@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc673241053@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc673241053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673764817
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      name = pname;
> +      exec = binaryName;
> +      icon = pname;
> +      desktopName = "Aether";
> +      genericName = meta.description;
> +      categories = "Network;";
> +      mimeType = "x-scheme-handler/aether";
> +    };

Can you give a reason why I should do that?

Unfortunately I have serious trouble to find the sources for the imported functions, so I don't know more about `copyDesktopItems` other than that it does not work as a substitute because some argument is missing...

Also please note that the original tarball does not come with a desktop file, so we _have_ to create one. As said I don't know what `copyDesktopItem` does but I assume is copies existing files?
