From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agi: init at 1.1.0-dev-20210413
Date: Tue, 13 Apr 2021 00:02:33 +0000
Message-ID: <119248.rc612028941@nixpkgs.nixlore.dev>
In-Reply-To: <119248.rc611858579@nixpkgs.nixlore.dev>
References: <119248@nixpkgs.nixlore.dev> <119248.rc611858579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119248#discussion_r612028941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/agi/default.nix b/pkgs/tools/graphics/agi/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      name = pname;
> +      desktopName = "Android GPU Inspector";
> +      exec = "agi";
> +      icon = "agi";
> +      type = "Application";
> +      categories = "Development;Debugger;Graphics;3DGraphics";
> +      terminal = "false";
> +    }}/share/applications $out/share

You can also inline it like https://github.com/NixOS/nixpkgs/blob/7248f89da2dab8bca3a9f4f11d0407d0c8e25e89/pkgs/applications/blockchains/mycrypto/default.nix#L20

> Which IMO looks way worse. Is there any guidelines on this? If no, I'd prefer to leave it as-is.

If we use the functions in an area we should use them fully not half.
