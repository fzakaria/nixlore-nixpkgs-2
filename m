From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agi: init at 1.1.0-dev-20210413
Date: Thu, 15 Apr 2021 00:16:14 +0000
Message-ID: <119248.rc613664730@nixpkgs.nixlore.dev>
In-Reply-To: <119248.rc611858579@nixpkgs.nixlore.dev>
References: <119248@nixpkgs.nixlore.dev> <119248.rc611858579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119248#discussion_r613664730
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

Sure, that makes sense.

I have not been able to get the function working, as with everything I've tried it simply ends up not copying over the desktop item.

My WIP derivation using `copyDesktopItems`: https://gist.github.com/IvarWithoutBones/7671f660157b6ba8206a5f787122594f
```
~/nix/nixpkgs/pkgs/tools/graphics/agi > ls ./result/share/
icons
```
