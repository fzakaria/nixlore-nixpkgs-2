From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 2.2.6
Date: Sun, 11 Sep 2022 03:31:24 +0000
Message-ID: <190545.rc967749904@nixpkgs.nixlore.dev>
In-Reply-To: <190545.patch.9c091d31af7b@nixpkgs.nixlore.dev>
References: <190545@nixpkgs.nixlore.dev> <190545.patch.9c091d31af7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190545#discussion_r967749904
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,74 @@
> +{ pkgs, stdenv }:
> +with pkgs;

Please list the dependencies explicitly.
```suggestion
{ lib, stdenv, firefox, others, here }:
```
