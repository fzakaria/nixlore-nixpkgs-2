From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agi: init at 1.1.0-dev-20210413
Date: Thu, 15 Apr 2021 20:29:38 +0000
Message-ID: <119248.rc614371206@nixpkgs.nixlore.dev>
In-Reply-To: <119248.rc611858579@nixpkgs.nixlore.dev>
References: <119248@nixpkgs.nixlore.dev> <119248.rc611858579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119248#discussion_r614371206
X-GitHub-Login: IvarWithoutBones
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

I've followed the example you posted, as I much prefer this over the `let ... in` block.

Done :+1:
