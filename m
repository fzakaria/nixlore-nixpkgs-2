From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy1: remove
Date: Fri, 02 Oct 2020 13:30:48 +0000
Message-ID: <99371.rc498822506@nixpkgs.nixlore.dev>
In-Reply-To: <99371.patch.9e7e0e9aa1af@nixpkgs.nixlore.dev>
References: <99371@nixpkgs.nixlore.dev> <99371.patch.9e7e0e9aa1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99371#discussion_r498822506
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -67,6 +67,7 @@ mapAliases ({
>    buildGo112Package = throw "buildGo112Package has been removed"; # added 2020-04-26
>    buildGo112Module = throw "buildGo112Module has been removed"; # added 2020-04-26
>    bundler_HEAD = bundler; # added 2015-11-15
> +  caddy1 = throw "caddy 1.x has been removed from nixpkgs, as it was unmaintained: https://github.com/caddyserver/caddy/blob/master/.github/SECURITY.md#supported-versions"; # added 2020-10-02

```suggestion
  caddy1 = throw "caddy 1.x has been removed from nixpkgs, as it is unmaintained: https://github.com/caddyserver/caddy/blob/master/.github/SECURITY.md#supported-versions"; # added 2020-10-02
```
