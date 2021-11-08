From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 09:55:06 +0000
Message-ID: <145035.rc744563021@nixpkgs.nixlore.dev>
In-Reply-To: <145035.patch.ab844b2cf3c1@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.patch.ab844b2cf3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744563021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webdav/default.nix b/pkgs/servers/webdav/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "19nhz6z8h4fxpy4gjx7zz69si499jak7qj9yb17x32lar5m88gvb";
> +
> +  meta = with lib; {
> +    description = "Simple WebDAV server";
> +    homepage = "https://github.com/hacdias/webdav";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pengmeiyu ];
> +    platforms = platforms.all;

```suggestion
```
default to linux + darwin.
