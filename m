From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Mon, 06 Dec 2021 16:02:41 +0000
Message-ID: <148959.rc763145093@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r763145093
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +        '';
> +      };
> +
> +      favicon = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        description = ''
> +          Path to custom favicon PNG image. This will be added to the page <HEAD> sections.

```suggestion
          Path to custom favicon PNG image. This will be added to the page &lt;HEAD&gt; sections.
```
that's probably the source of your manual troubles
