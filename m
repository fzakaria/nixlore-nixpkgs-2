From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Thu, 21 Jan 2021 20:42:45 +0000
Message-ID: <107405.rc562184142@nixpkgs.nixlore.dev>
In-Reply-To: <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev> <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#discussion_r562184142
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -0,0 +1,229 @@
> [...]
> +, cups ? null
> +, AppKit
> +, Cocoa
> +}:
> +
> +assert cupsSupport -> cups != null;
> +
> +with stdenv.lib;

```suggestion
with lib;
```
