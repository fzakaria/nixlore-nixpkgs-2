From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Tue, 23 Jan 2024 09:49:36 +0000
Message-ID: <259275.rc1463002763@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1463002763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -501,6 +501,26 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +  ```
> +  services.caddy = {
> +    enable = true;
> +    package = pkgs.caddy.override {
> +      externalPlugins = [
> +        {name = "coraza"; repo = "github.com/corazawaf/coraza-caddy/v2"; version = "v2.0.0-rc.3";}
> +        {name = "cache-handler"; repo = "github.com/caddyserver/cache-handler"; version = "v0.9.0";}
> +        {name = "ratelimit"; repo = "github.com/mholt/caddy-ratelimit"; version = "2dc0d586f0b87e983757c403bc0929ddeb84a537";}

```suggestion
        { name = "coraza"; repo = "github.com/corazawaf/coraza-caddy/v2"; version = "v2.0.0-rc.3"; }
        { name = "cache-handler"; repo = "github.com/caddyserver/cache-handler"; version = "v0.9.0"; }
        { name = "ratelimit"; repo = "github.com/mholt/caddy-ratelimit"; version = "2dc0d586f0b87e983757c403bc0929ddeb84a537"; }
```
