From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Fri, 18 Mar 2022 14:46:47 +0000
Message-ID: <164697.rc830071334@nixpkgs.nixlore.dev>
In-Reply-To: <164697.patch.182e95644c34@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.patch.182e95644c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r830071334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
> @@ -0,0 +1,99 @@
> [...]
> +    rm $out/share/postman/Postman
> +
> +    mkdir -p $out/bin
> +    ln -s $out/share/postman/postman $out/bin/postman
> +
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +

```suggestion
```
Use copyDesktopItems instead.
